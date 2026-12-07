import 'package:equatable/equatable.dart';

import 'maintenance_entry_entity.dart';

/// خطة صيانة دورية: كل كام كم و/أو كل كام شهر.
class MaintenancePlanEntity extends Equatable {
  const MaintenancePlanEntity({
    required this.id,
    required this.userId,
    required this.vehicleId,
    required this.category,
    required this.createdAt,
    this.intervalKm,
    this.intervalMonths,
    this.lastServiceKm,
    this.lastServiceDate,
  });

  final String id;
  final String userId;
  final String vehicleId;
  final MaintenanceCategory category;
  final int? intervalKm;
  final int? intervalMonths;
  final int? lastServiceKm;
  final DateTime? lastServiceDate;
  final DateTime createdAt;

  /// نسخة بعد ما الصيانة اتعملت (بتبدأ العدّ من جديد).
  MaintenancePlanEntity withLastService(int km, DateTime date) =>
      MaintenancePlanEntity(
        id: id,
        userId: userId,
        vehicleId: vehicleId,
        category: category,
        intervalKm: intervalKm,
        intervalMonths: intervalMonths,
        lastServiceKm: km,
        lastServiceDate: date,
        createdAt: createdAt,
      );

  @override
  List<Object?> get props => [
        id,
        userId,
        vehicleId,
        category,
        intervalKm,
        intervalMonths,
        lastServiceKm,
        lastServiceDate,
        createdAt,
      ];
}
