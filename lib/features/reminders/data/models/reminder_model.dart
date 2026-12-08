import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/map_type_adapter.dart';
import '../../../../core/utils/firestore_parsing.dart';
import '../../domain/entities/reminder_entity.dart';

class ReminderModel extends ReminderEntity {
  const ReminderModel({
    required super.id,
    required super.userId,
    required super.vehicleId,
    required super.planId,
    required super.notificationId,
    required super.enabled,
    required super.createdAt,
    super.dueDate,
    super.dueKm,
    super.notifyBeforeDays,
    super.notifyBeforeKm,
    this.synced = false,
  });

  final bool synced;

  factory ReminderModel.fromEntity(ReminderEntity e, {bool synced = false}) =>
      ReminderModel(
        id: e.id,
        userId: e.userId,
        vehicleId: e.vehicleId,
        planId: e.planId,
        notificationId: e.notificationId,
        enabled: e.enabled,
        dueDate: e.dueDate,
        dueKm: e.dueKm,
        notifyBeforeDays: e.notifyBeforeDays,
        notifyBeforeKm: e.notifyBeforeKm,
        createdAt: e.createdAt,
        synced: synced,
      );

  factory ReminderModel.fromMap(Map<String, dynamic> map) => ReminderModel(
        id: map['id'] as String,
        userId: map['userId'] as String,
        vehicleId: map['vehicleId'] as String,
        planId: map['planId'] as String,
        notificationId: parseInt(map['notificationId']),
        enabled: map['enabled'] as bool? ?? true,
        dueDate: parseDateOrNull(map['dueDate']),
        dueKm: (map['dueKm'] as num?)?.toInt(),
        notifyBeforeDays: (map['notifyBeforeDays'] as num?)?.toInt() ?? 7,
        notifyBeforeKm: (map['notifyBeforeKm'] as num?)?.toInt() ?? 500,
        createdAt: parseDate(map['createdAt']),
        synced: map['synced'] as bool? ?? false,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'userId': userId,
        'vehicleId': vehicleId,
        'planId': planId,
        'notificationId': notificationId,
        'enabled': enabled,
        'dueDate': dueDate,
        'dueKm': dueKm,
        'notifyBeforeDays': notifyBeforeDays,
        'notifyBeforeKm': notifyBeforeKm,
        'createdAt': createdAt,
        'synced': synced,
      };

  Map<String, dynamic> toFirestoreMap() => toMap()..remove('synced');

  ReminderModel copyWith({bool? enabled, bool? synced}) => ReminderModel(
        id: id,
        userId: userId,
        vehicleId: vehicleId,
        planId: planId,
        notificationId: notificationId,
        enabled: enabled ?? this.enabled,
        dueDate: dueDate,
        dueKm: dueKm,
        notifyBeforeDays: notifyBeforeDays,
        notifyBeforeKm: notifyBeforeKm,
        createdAt: createdAt,
        synced: synced ?? this.synced,
      );

  @override
  List<Object?> get props => [...super.props, synced];
}

class ReminderModelAdapter extends MapTypeAdapter<ReminderModel> {
  @override
  int get typeId => HiveTypeIds.reminder;

  @override
  Map<String, dynamic> toMap(ReminderModel value) => value.toMap();

  @override
  ReminderModel fromMap(Map<String, dynamic> map) => ReminderModel.fromMap(map);
}
