import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/map_type_adapter.dart';
import '../../../../core/utils/firestore_parsing.dart';
import '../../domain/entities/maintenance_entry_entity.dart';

class MaintenanceEntryModel extends MaintenanceEntryEntity {
  const MaintenanceEntryModel({
    required super.id,
    required super.userId,
    required super.vehicleId,
    required super.category,
    required super.odometerKm,
    required super.cost,
    required super.date,
    required super.createdAt,
    super.notes,
    this.synced = false,
  });

  final bool synced;

  factory MaintenanceEntryModel.fromEntity(
    MaintenanceEntryEntity e, {
    bool synced = false,
  }) =>
      MaintenanceEntryModel(
        id: e.id,
        userId: e.userId,
        vehicleId: e.vehicleId,
        category: e.category,
        odometerKm: e.odometerKm,
        cost: e.cost,
        date: e.date,
        notes: e.notes,
        createdAt: e.createdAt,
        synced: synced,
      );

  factory MaintenanceEntryModel.fromMap(Map<String, dynamic> map) =>
      MaintenanceEntryModel(
        id: map['id'] as String,
        userId: map['userId'] as String,
        vehicleId: map['vehicleId'] as String,
        category: enumFromName(
          MaintenanceCategory.values,
          map['category'],
          MaintenanceCategory.other,
        ),
        odometerKm: parseInt(map['odometerKm']),
        cost: parseDouble(map['cost']),
        date: parseDate(map['date']),
        notes: map['notes'] as String?,
        createdAt: parseDate(map['createdAt']),
        synced: map['synced'] as bool? ?? false,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'userId': userId,
        'vehicleId': vehicleId,
        'category': category.name,
        'odometerKm': odometerKm,
        'cost': cost,
        'date': date,
        'notes': notes,
        'createdAt': createdAt,
        'synced': synced,
      };

  Map<String, dynamic> toFirestoreMap() => toMap()..remove('synced');

  MaintenanceEntryModel copyWith({bool? synced}) => MaintenanceEntryModel(
        id: id,
        userId: userId,
        vehicleId: vehicleId,
        category: category,
        odometerKm: odometerKm,
        cost: cost,
        date: date,
        notes: notes,
        createdAt: createdAt,
        synced: synced ?? this.synced,
      );

  @override
  List<Object?> get props => [...super.props, synced];
}

class MaintenanceEntryModelAdapter extends MapTypeAdapter<MaintenanceEntryModel> {
  @override
  int get typeId => HiveTypeIds.maintenanceEntry;

  @override
  Map<String, dynamic> toMap(MaintenanceEntryModel value) => value.toMap();

  @override
  MaintenanceEntryModel fromMap(Map<String, dynamic> map) =>
      MaintenanceEntryModel.fromMap(map);
}
