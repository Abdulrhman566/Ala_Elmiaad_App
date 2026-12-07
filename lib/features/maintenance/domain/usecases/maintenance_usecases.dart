import 'package:injectable/injectable.dart';

import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../reminders/domain/services/reminder_planner.dart';
import '../../../vehicles/domain/repositories/vehicle_repository.dart';
import '../entities/maintenance_entry_entity.dart';
import '../repositories/maintenance_entry_repository.dart';
import '../repositories/maintenance_plan_repository.dart';

/// بعد أي تغيير في سجل صيانة: نرفع عداد العربية لو لازم، ونبدأ عدّ الخطة المطابقة
/// من آخر صيانة من نفس النوع، ونعيد حساب التذكير.
class _AfterEntryChange {
  _AfterEntryChange(this._vehicles, this._entries, this._plans, this._planner);

  final VehicleRepository _vehicles;
  final MaintenanceEntryRepository _entries;
  final MaintenancePlanRepository _plans;
  final ReminderPlanner _planner;

  Future<void> run(MaintenanceEntryEntity entry, {bool bumpOdometer = true}) async {
    final vehicle = _vehicles.find(entry.vehicleId);
    if (bumpOdometer && vehicle != null && entry.odometerKm > vehicle.odometerKm) {
      await _vehicles.save(vehicle.withOdometer(entry.odometerKm, DateTime.now()));
    }
    final sameKind = _entries
        .readAll(entry.userId)
        .where((e) => e.vehicleId == entry.vehicleId && e.category == entry.category)
        .toList();
    if (sameKind.isEmpty) return;
    sameKind.sort((a, b) {
      final byDate = b.date.compareTo(a.date);
      return byDate != 0 ? byDate : b.odometerKm.compareTo(a.odometerKm);
    });
    final latest = sameKind.first;
    final plans = _plans.readAll(entry.userId).where(
          (p) => p.vehicleId == entry.vehicleId && p.category == entry.category,
        );
    for (final plan in plans) {
      final updated = plan.withLastService(latest.odometerKm, latest.date);
      await _plans.save(updated);
      await _planner.rebuildForPlan(updated);
    }
  }
}

/// تسجيل صيانة جديدة أو تعديل صيانة موجودة (نفس الـ id).
@lazySingleton
class SaveMaintenanceEntryUseCase
    implements UseCase<void, MaintenanceEntryEntity> {
  SaveMaintenanceEntryUseCase(
    this._entries,
    VehicleRepository vehicles,
    MaintenancePlanRepository plans,
    ReminderPlanner planner,
  ) : _after = _AfterEntryChange(vehicles, _entries, plans, planner);

  final MaintenanceEntryRepository _entries;
  final _AfterEntryChange _after;

  @override
  Future<Result<void>> call(MaintenanceEntryEntity entry) async {
    final saved = await _entries.save(entry);
    if (saved is Err<void>) return saved;
    try {
      await _after.run(entry);
      return const Ok<void>(null);
    } catch (e) {
      return Err<void>(mapExceptionToFailure(e));
    }
  }
}

@lazySingleton
class DeleteMaintenanceEntryUseCase
    implements UseCase<void, MaintenanceEntryEntity> {
  DeleteMaintenanceEntryUseCase(
    this._entries,
    VehicleRepository vehicles,
    MaintenancePlanRepository plans,
    ReminderPlanner planner,
  ) : _after = _AfterEntryChange(vehicles, _entries, plans, planner);

  final MaintenanceEntryRepository _entries;
  final _AfterEntryChange _after;

  @override
  Future<Result<void>> call(MaintenanceEntryEntity entry) async {
    final deleted = await _entries.delete(entry.id);
    if (deleted is Err<void>) return deleted;
    try {
      await _after.run(entry, bumpOdometer: false);
      return const Ok<void>(null);
    } catch (e) {
      return Err<void>(mapExceptionToFailure(e));
    }
  }
}
