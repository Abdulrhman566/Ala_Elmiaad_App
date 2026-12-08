import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../../core/locale/settings_store.dart';
import '../../../../core/utils/category_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/reminder_view.dart';
import '../../domain/services/reminder_notifier.dart';

const String _actionDone = 'done';
const String _actionSnooze = 'snooze';
const String _channelId = 'maintenance_reminders';
const String _iosCategory = 'maintenance_actions';

@LazySingleton(as: ReminderNotifier)
class LocalReminderNotifier implements ReminderNotifier {
  LocalReminderNotifier(this._store);

  final SettingsStore _store;
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final StreamController<NotificationCommand> _commands =
      StreamController<NotificationCommand>.broadcast();
  NotificationCommand? _launchCommand;
  bool _ready = false;

  @override
  Stream<NotificationCommand> get commands => _commands.stream;

  @override
  NotificationCommand? takeLaunchCommand() {
    final command = _launchCommand;
    _launchCommand = null;
    return command;
  }

  NotificationCommand? _parse(NotificationResponse response) {
    final id = response.payload;
    if (id == null || id.isEmpty) return null;
    return switch (response.actionId) {
      _actionDone => NotificationCommand(NotificationCommandType.done, id),
      _actionSnooze => NotificationCommand(NotificationCommandType.snooze, id),
      _ => NotificationCommand(NotificationCommandType.open, id),
    };
  }

  @override
  Future<void> init() async {
    final darwin = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      notificationCategories: [
        DarwinNotificationCategory(
          _iosCategory,
          actions: <DarwinNotificationAction>[
            DarwinNotificationAction.plain(
              _actionDone,
              'Done',
              options: <DarwinNotificationActionOption>{
                DarwinNotificationActionOption.foreground,
              },
            ),
            DarwinNotificationAction.plain(
              _actionSnooze,
              'Snooze',
              options: <DarwinNotificationActionOption>{
                DarwinNotificationActionOption.foreground,
              },
            ),
          ],
        ),
      ],
    );
    final settings = InitializationSettings(
      android: const AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: darwin,
    );
    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (response) {
        final command = _parse(response);
        if (command != null) _commands.add(command);
      },
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    final response = launch?.notificationResponse;
    if (launch != null && launch.didNotificationLaunchApp && response != null) {
      _launchCommand = _parse(response);
    }
    _ready = true;
  }

  @override
  Future<bool> requestPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) {
      return await ios.requestPermissions(alert: true, badge: true, sound: true) ??
          false;
    }
    return false;
  }

  NotificationDetails _details(AppLocalizations l10n) => NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          l10n.notifChannelName,
          channelDescription: l10n.notifChannelDescription,
          importance: Importance.high,
          priority: Priority.high,
          // يظهر المحتوى والأزرار على شاشة القفل.
          visibility: NotificationVisibility.public,
          category: AndroidNotificationCategory.reminder,
          actions: <AndroidNotificationAction>[
            AndroidNotificationAction(
              _actionDone,
              l10n.notifActionDone,
              showsUserInterface: true,
            ),
            AndroidNotificationAction(
              _actionSnooze,
              l10n.notifActionSnooze,
              showsUserInterface: true,
            ),
          ],
        ),
        iOS: const DarwinNotificationDetails(categoryIdentifier: _iosCategory),
      );

  String _vehicleName(ReminderView v) =>
      '${v.vehicle.brand} ${v.vehicle.model}'.trim();

  (String, String) _text(ReminderView v, AppLocalizations l10n,
      {bool dueToday = false}) {
    final category = v.plan.category.label(l10n);
    final vehicle = _vehicleName(v);
    if (v.status == ReminderStatus.late) {
      return (l10n.notifLateTitle(category), l10n.notifLateBody(vehicle));
    }
    if (dueToday) {
      return (l10n.notifDueTodayTitle(category), l10n.notifDueTodayBody(vehicle));
    }
    return (l10n.notifSoonTitle(category), l10n.notifSoonBody(vehicle));
  }

  DateTime _at9(DateTime date) => DateTime(date.year, date.month, date.day, 9);

  Future<void> _schedule(
    int id,
    DateTime when,
    String title,
    String body,
    String payload,
    AppLocalizations l10n,
  ) =>
      _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        // نفس اللحظة بالضبط، من غير ما نحتاج اسم المنطقة الزمنية للجهاز.
        scheduledDate: tz.TZDateTime.from(when, tz.UTC),
        notificationDetails: _details(l10n),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: payload,
      );

  @override
  Future<void> sync(List<ReminderView> views, AppLocalizations l10n) async {
    if (!_ready) return;
    await _plugin.cancelAllPendingNotifications();
    final now = DateTime.now();
    for (final v in views) {
      final r = v.reminder;
      if (!r.enabled) {
        await _store.setLastNotifiedStatus(r.id, 0);
        continue;
      }
      final soonId = r.notificationId * 2;
      final dueId = r.notificationId * 2 + 1;

      final snoozeUntil = _store.snoozeUntil(r.id);
      if (snoozeUntil != null && snoozeUntil.isAfter(now)) {
        final (title, body) = _text(v, l10n);
        await _schedule(dueId, snoozeUntil, title, body, r.id, l10n);
        continue;
      }

      final dueDate = r.dueDate;
      if (dueDate != null) {
        final due9 = _at9(dueDate);
        final soon9 = _at9(dueDate.subtract(Duration(days: r.notifyBeforeDays)));
        if (soon9.isAfter(now) && soon9.isBefore(due9)) {
          await _schedule(
            soonId,
            soon9,
            l10n.notifSoonTitle(v.plan.category.label(l10n)),
            l10n.notifSoonBody(_vehicleName(v)),
            r.id,
            l10n,
          );
        }
        if (due9.isAfter(now)) {
          final (title, body) = _text(v, l10n, dueToday: true);
          await _schedule(dueId, due9, title, body, r.id, l10n);
        }
      }

      // إشعار فوري لما الحالة تسوء (لازم للتذكير بالكيلومترات).
      final last = _store.lastNotifiedStatus(r.id);
      if (v.status.index > last) {
        final (title, body) = _text(v, l10n);
        await _plugin.show(
          id: v.status == ReminderStatus.late ? dueId : soonId,
          title: title,
          body: body,
          notificationDetails: _details(l10n),
          payload: r.id,
        );
      }
      await _store.setLastNotifiedStatus(r.id, v.status.index);
    }
  }

  @override
  Future<void> snooze(String reminderId) {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1, 9);
    return _store.setSnoozeUntil(reminderId, tomorrow);
  }
}
