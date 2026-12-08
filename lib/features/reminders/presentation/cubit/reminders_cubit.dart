import 'dart:async';

import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:ala_elmiaad_app/features/reminders/domain/services/reminder_claculator.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/locale/settings_store.dart';
import '../../../../core/session/session_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../maintenance/domain/entities/maintenance_plan_entity.dart';
import '../../../maintenance/domain/repositories/maintenance_plan_repository.dart';
import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../../../vehicles/domain/repositories/vehicle_repository.dart';
import '../../domain/entities/reminder_entity.dart';
import '../../domain/entities/reminder_view.dart';
import '../../domain/repositories/reminder_repository.dart';
import '../../domain/services/reminder_notifier.dart';

class RemindersState extends Equatable {
  const RemindersState({this.status = DataStatus.loading, this.views = const []});

  final DataStatus status;

  /// كل التذكيرات مرتّبة بالأولوية (المتأخر الأول).
  final List<ReminderView> views;

  List<ReminderView> forVehicle(String? vehicleId) =>
      views.where((v) => v.vehicle.id == vehicleId).toList();

  int count(String? vehicleId, ReminderStatus status) => views
      .where((v) =>
          v.vehicle.id == vehicleId &&
          v.reminder.enabled &&
          v.status == status)
      .length;

  @override
  List<Object?> get props => [status, views];
}

/// بيربط العربيات + الخطط + التذكيرات ويحسب الحالة، وبيجدول الإشعارات.
@injectable
class RemindersCubit extends Cubit<RemindersState> {
  RemindersCubit(
    this._vehicles,
    this._plans,
    this._reminders,
    this._notifier,
    this._settings,
    this._session,
  ) : super(const RemindersState()) {
    final uid = _session.uid;
    if (uid == null) {
      emit(const RemindersState(status: DataStatus.failure));
      return;
    }
    _vehicleList = _vehicles.readAll(uid);
    _planList = _plans.readAll(uid);
    _reminderList = _reminders.readAll(uid);
    _subscriptions = [
      _vehicles.watch(uid).listen((d) {
        _vehicleList = d;
        _recompute();
      }),
      _plans.watch(uid).listen((d) {
        _planList = d;
        _recompute();
      }),
      _reminders.watch(uid).listen((d) {
        _reminderList = d;
        _recompute();
      }),
    ];
    _recompute();
  }

  final VehicleRepository _vehicles;
  final MaintenancePlanRepository _plans;
  final ReminderRepository _reminders;
  final ReminderNotifier _notifier;
  final SettingsStore _settings;
  final SessionProvider _session;

  List<VehicleEntity> _vehicleList = const [];
  List<MaintenancePlanEntity> _planList = const [];
  List<ReminderEntity> _reminderList = const [];
  List<StreamSubscription<Object?>> _subscriptions = const [];
  Timer? _debounce;

  void _recompute() {
    if (isClosed) return;
    emit(
      RemindersState(
        status: DataStatus.ready,
        views: ReminderCalculator.computeAll(
          reminders: _reminderList,
          plans: _planList,
          vehicles: _vehicleList,
          now: DateTime.now(),
        ),
      ),
    );
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), resyncNotifications);
  }

  /// بيحسب الحالات تاني (لما التطبيق يرجع للواجهة مثلاً، علشان الأيام عدّت).
  void refresh() => _recompute();

  Future<void> resyncNotifications() async {
    if (isClosed) return;
    final code = _settings.languageCode ?? 'ar';
    final l10n = lookupAppLocalizations(Locale(code));
    try {
      await _notifier.sync(state.views, l10n);
    } catch (_) {
      // فشل الجدولة (إذن مرفوض مثلاً) ما يوقفش التطبيق.
    }
  }

  Future<Result<void>> setEnabled(ReminderView view, bool enabled) =>
      _reminders.save(view.reminder.withEnabled(enabled));

  Future<void> snooze(String reminderId) async {
    await _notifier.snooze(reminderId);
    await resyncNotifications();
  }

  @override
  Future<void> close() async {
    _debounce?.cancel();
    for (final s in _subscriptions) {
      await s.cancel();
    }
    return super.close();
  }
}
