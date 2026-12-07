import 'package:equatable/equatable.dart';

enum MaintenanceCategory {
  oil,
  oilFilter,
  airFilter,
  tires,
  brakes,
  battery,
  chain,
  other,
}

/// عملية صيانة اتسجّلت فعلاً (تاريخ + عداد + تكلفة).
class MaintenanceEntryEntity extends Equatable {
  const MaintenanceEntryEntity({
    required this.id,
    required this.userId,
    required this.vehicleId,
    required this.category,
    required this.odometerKm,
    required this.cost,
    required this.date,
    required this.createdAt,
    this.notes,
  });

  final String id;
  final String userId;
  final String vehicleId;
  final MaintenanceCategory category;
  final int odometerKm;
  final double cost;
  final DateTime date;
  final String? notes;
  final DateTime createdAt;

  @override
  List<Object?> get props =>
      [id, userId, vehicleId, category, odometerKm, cost, date, notes, createdAt];
}
