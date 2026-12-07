import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/map_type_adapter.dart';
import '../../../../core/utils/firestore_parsing.dart';
import '../../domain/entities/maintenance_entry_entity.dart';
import '../../domain/entities/maintenance_plan_entity.dart';

class MaintenancePlanModel extends MaintenancePlanEntity {
  const MaintenancePlanModel({
    required super.id,
    required super.userId,
    required super.vehicleId,
    required super.category,
    required super.createdAt,
    super.intervalKm,
    super.intervalMonths,
    super.lastServiceKm,
    super.lastServiceDate,
    this.synced = false,
  });

  final bool synced;

  factory MaintenancePlanModel.fromEntity(
    MaintenancePlanEntity e, {
    bool synced = false,
  }) =>
      MaintenancePlanModel(
        id: e.id,
        userId: e.userId,
        vehicleId: e.vehicleId,
        category: e.category,
        intervalKm: e.intervalKm,
        intervalMonths: e.intervalMonths,
        lastServiceKm: e.lastServiceKm,
        lastServiceDate: e.lastServiceDate,
        createdAt: e.createdAt,
        synced: synced,
      );

  factory MaintenancePlanModel.fromMap(Map<String, dynamic> map) =>
      MaintenancePlanModel(
        id: map['id'] as String,
        userId: map['userId'] as String,
        vehicleId: map['vehicleId'] as String,
        category: enumFromName(
          MaintenanceCategory.values,
          map['category'],
          MaintenanceCategory.other,
        ),
        intervalKm: (map['intervalKm'] as num?)?.toInt(),
        intervalMonths: (map['intervalMonths'] as num?)?.toInt(),
        lastServiceKm: (map['lastServiceKm'] as num?)?.toInt(),
        lastServiceDate: parseDateOrNull(map['lastServiceDate']),
        createdAt: parseDate(map['createdAt']),
        synced: map['synced'] as bool? ?? false,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'userId': userId,
        'vehicleId': vehicleId,
        'category': category.name,
        'intervalKm': intervalKm,
        'intervalMonths': intervalMonths,
        'lastServiceKm': lastServiceKm,
        'lastServiceDate': lastServiceDate,
        'createdAt': createdAt,
        'synced': synced,
      };

  Map<String, dynamic> toFirestoreMap() => toMap()..remove('synced');

  MaintenancePlanModel copyWith({bool? synced}) => MaintenancePlanModel(
        id: id,
        userId: userId,
        vehicleId: vehicleId,
        category: category,
        intervalKm: intervalKm,
        intervalMonths: intervalMonths,
        lastServiceKm: lastServiceKm,
        lastServiceDate: lastServiceDate,
        createdAt: createdAt,
        synced: synced ?? this.synced,
      );

  @override
  List<Object?> get props => [...super.props, synced];
}

class MaintenancePlanModelAdapter extends MapTypeAdapter<MaintenancePlanModel> {
  @override
  int get typeId => HiveTypeIds.maintenancePlan;

  @override
  Map<String, dynamic> toMap(MaintenancePlanModel value) => value.toMap();

  @override
  MaintenancePlanModel fromMap(Map<String, dynamic> map) =>
      MaintenancePlanModel.fromMap(map);
}
