import '../../../../l10n/app_localizations.dart';
import '../entities/reminder_view.dart';

enum NotificationCommandType { done, snooze, open }

/// أمر جاي من ضغطة على إشعار أو على زرار فيه.
class NotificationCommand {
  const NotificationCommand(this.type, this.reminderId);

  final NotificationCommandType type;
  final String reminderId;
}

abstract interface class ReminderNotifier {
  Future<void> init();

  /// بيطلب إذن الإشعارات. true لو اتمنح.
  Future<bool> requestPermission();

  /// بيعيد جدولة كل الإشعارات من التذكيرات الحالية.
  Future<void> sync(List<ReminderView> views, AppLocalizations l10n);

  /// يأجّل تذكير لبكره الساعة 9 الصبح.
  Future<void> snooze(String reminderId);

  Stream<NotificationCommand> get commands;

  /// الأمر اللي فتح التطبيق (لو اتفتح من إشعار)، مرة واحدة.
  NotificationCommand? takeLaunchCommand();
}
