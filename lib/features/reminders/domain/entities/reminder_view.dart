import 'package:equatable/equatable.dart';

import '../../../maintenance/domain/entities/maintenance_plan_entity.dart';
import '../../../vehicles/domain/entities/vehicle_entity.dart';
import 'reminder_entity.dart';

/// حالة التذكير: سليم / قريب / متأخر.
enum ReminderStatus { ok, soon, late }

/// تذكير بعد الحساب: التذكير + الخطة + العربية + الحالة والمتبقي.
class ReminderView extends Equatable {
  const ReminderView({
    required this.reminder,
    required this.plan,
    required this.vehicle,
    required this.status,
    required this.urgency,
    this.daysLeft,
    this.kmLeft,
  });

  final ReminderEntity reminder;
  final MaintenancePlanEntity plan;
  final VehicleEntity vehicle;
  final ReminderStatus status;

  /// الأيام المتبقية (سالب = متأخر)، null لو التذكير مش بتاريخ.
  final int? daysLeft;

  /// الكيلومترات المتبقية (سالب = متأخر)، null لو التذكير مش بالعداد.
  final int? kmLeft;

  /// مقياس الأولوية: الأصغر أهم. سالب = متأخر، من 0 لـ 1 = قريب، أكبر من 1 = سليم.
  final double urgency;

  @override
  List<Object?> get props =>
      [reminder, plan, vehicle, status, daysLeft, kmLeft, urgency];
}
