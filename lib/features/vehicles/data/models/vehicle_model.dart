import 'package:ala_elmiaad_app/core/storage/map_type_adapter.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/firestore_parsing.dart';
import '../../domain/entities/vehicle_entity.dart';

class VehicleModel extends VehicleEntity {
  const VehicleModel({
    required super.id,
    required super.userId,
    required super.type,
    required super.brand,
    required super.model,
    required super.year,
    required super.odometerKm,
    required super.createdAt,
    required super.updatedAt,
    super.plate,
    this.synced = false,
  });

  final bool synced;

  factory VehicleModel.fromEntity(VehicleEntity e, {bool synced = false}) =>
      VehicleModel(
        id: e.id,
        userId: e.userId,
        type: e.type,
        brand: e.brand,
        model: e.model,
        year: e.year,
        odometerKm: e.odometerKm,
        plate: e.plate,
        createdAt: e.createdAt,
        updatedAt: e.updatedAt,
        synced: synced,
      );

  factory VehicleModel.fromMap(Map<String, dynamic> map) => VehicleModel(
        id: map['id'] as String,
        userId: map['userId'] as String,
        type: enumFromName(VehicleType.values, map['type'], VehicleType.car),
        brand: map['brand'] as String? ?? '',
        model: map['model'] as String? ?? '',
        year: parseInt(map['year']),
        odometerKm: parseInt(map['odometerKm']),
        plate: map['plate'] as String?,
        createdAt: parseDate(map['createdAt']),
        updatedAt: parseDate(map['updatedAt']),
        synced: map['synced'] as bool? ?? false,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'userId': userId,
        'type': type.name,
        'brand': brand,
        'model': model,
        'year': year,
        'odometerKm': odometerKm,
        'plate': plate,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        'synced': synced,
      };

  Map<String, dynamic> toFirestoreMap() => toMap()..remove('synced');

  VehicleModel copyWith({int? odometerKm, DateTime? updatedAt, bool? synced}) =>
      VehicleModel(
        id: id,
        userId: userId,
        type: type,
        brand: brand,
        model: model,
        year: year,
        odometerKm: odometerKm ?? this.odometerKm,
        plate: plate,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        synced: synced ?? this.synced,
      );

  @override
  List<Object?> get props => [...super.props, synced];
}

class VehicleModelAdapter extends MapTypeAdapter<VehicleModel> {
  @override
  int get typeId => HiveTypeIds.vehicle;

  @override
  Map<String, dynamic> toMap(VehicleModel value) => value.toMap();

  @override
  VehicleModel fromMap(Map<String, dynamic> map) => VehicleModel.fromMap(map);
}
