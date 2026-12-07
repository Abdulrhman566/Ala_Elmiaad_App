import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../maintenance/domain/repositories/maintenance_entry_repository.dart';
import '../../../maintenance/domain/repositories/maintenance_plan_repository.dart';
import '../../../reminders/domain/repositories/reminder_repository.dart';
import '../entities/vehicle_entity.dart';
import '../repositories/vehicle_repository.dart';

class UpdateOdometerParams extends Equatable {
  const UpdateOdometerParams(this.vehicle, this.newKm);

  final VehicleEntity vehicle;
  final int newKm;

  @override
  List<Object?> get props => [vehicle, newKm];
}

/// تحديث العداد يدوياً. العداد ما ينفعش ينزل. التذكيرات بتتحسب تاني لوحدها
/// لأن RemindersCubit بيسمع على تغيّر العربيات.
@lazySingleton
class UpdateOdometerUseCase implements UseCase<void, UpdateOdometerParams> {
  UpdateOdometerUseCase(this._vehicles);
  final VehicleRepository _vehicles;

  @override
  Future<Result<void>> call(UpdateOdometerParams params) {
    if (params.newKm < params.vehicle.odometerKm) {
      return Future.value(const Err<void>(Failure(ErrorKey.invalidOdometer)));
    }
    return _vehicles
        .save(params.vehicle.withOdometer(params.newKm, DateTime.now()));
  }
}

/// مسح عربية ومعاها سجل الصيانة والخطط والتذكيرات بتاعتها.
@lazySingleton
class DeleteVehicleUseCase implements UseCase<void, VehicleEntity> {
  DeleteVehicleUseCase(this._vehicles, this._entries, this._plans, this._reminders);

  final VehicleRepository _vehicles;
  final MaintenanceEntryRepository _entries;
  final MaintenancePlanRepository _plans;
  final ReminderRepository _reminders;

  @override
  Future<Result<void>> call(VehicleEntity vehicle) async {
    final uid = vehicle.userId;
    final id = vehicle.id;
    final results = [
      await _entries.deleteWhere(uid, (e) => e.vehicleId == id),
      await _plans.deleteWhere(uid, (p) => p.vehicleId == id),
      await _reminders.deleteWhere(uid, (r) => r.vehicleId == id),
      await _vehicles.delete(id),
    ];
    for (final r in results) {
      if (r is Err<void>) return r;
    }
    return const Ok<void>(null);
  }
}
