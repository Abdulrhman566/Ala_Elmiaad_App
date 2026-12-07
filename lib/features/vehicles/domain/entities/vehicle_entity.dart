import 'package:equatable/equatable.dart';

enum VehicleType { car, motorcycle }

class VehicleEntity extends Equatable {
  const VehicleEntity({
    required this.id,
    required this.userId,
    required this.type,
    required this.brand,
    required this.model,
    required this.year,
    required this.odometerKm,
    required this.createdAt,
    required this.updatedAt,
    this.plate,
  });

  final String id;
  final String userId;
  final VehicleType type;
  final String brand;
  final String model;
  final int year;
  final int odometerKm;
  final String? plate;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// نسخة بعداد جديد (تحديث العداد اليدوي أو من تسجيل صيانة).
  VehicleEntity withOdometer(int km, DateTime at) => VehicleEntity(
        id: id,
        userId: userId,
        type: type,
        brand: brand,
        model: model,
        year: year,
        odometerKm: km,
        plate: plate,
        createdAt: createdAt,
        updatedAt: at,
      );

  @override
  List<Object?> get props =>
      [id, userId, type, brand, model, year, odometerKm, plate, createdAt, updatedAt];
}
