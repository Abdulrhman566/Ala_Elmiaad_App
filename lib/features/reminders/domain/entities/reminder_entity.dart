import 'package:equatable/equatable.dart';

/// تذكير مرتبط بخطة صيانة: بالتاريخ و/أو بالكيلومترات.
class ReminderEntity extends Equatable {
  const ReminderEntity({
    required this.id,
    required this.userId,
    required this.vehicleId,
    required this.planId,
    required this.notificationId,
    required this.enabled,
    required this.createdAt,
    this.dueDate,
    this.dueKm,
    this.notifyBeforeDays = 7,
    this.notifyBeforeKm = 500,
  });

  final String id;
  final String userId;
  final String vehicleId;
  final String planId;

  /// رقم الإشعار المحلي (flutter_local_notifications بيحتاج int).
  final int notificationId;
  final bool enabled;
  final DateTime? dueDate;
  final int? dueKm;
  final int notifyBeforeDays;
  final int notifyBeforeKm;
  final DateTime createdAt;

  ReminderEntity withEnabled(bool value) => ReminderEntity(
        id: id,
        userId: userId,
        vehicleId: vehicleId,
        planId: planId,
        notificationId: notificationId,
        enabled: value,
        dueDate: dueDate,
        dueKm: dueKm,
        notifyBeforeDays: notifyBeforeDays,
        notifyBeforeKm: notifyBeforeKm,
        createdAt: createdAt,
      );

  @override
  List<Object?> get props => [
        id,
        userId,
        vehicleId,
        planId,
        notificationId,
        enabled,
        dueDate,
        dueKm,
        notifyBeforeDays,
        notifyBeforeKm,
        createdAt,
      ];
}
