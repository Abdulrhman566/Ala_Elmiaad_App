import '../../../../core/utils/date_math.dart';
import '../../../maintenance/domain/entities/maintenance_plan_entity.dart';
import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../entities/reminder_entity.dart';
import '../entities/reminder_view.dart';

/// منطق حالة التذكير (سليم / قريب / متأخر). كله دوال صافية سهلة الاختبار.
///
/// - متأخر: التاريخ عدّى (أيام < 0) أو العداد عدّى (كم < 0).
/// - قريب: باقي أيام <= notifyBeforeDays أو باقي كم <= notifyBeforeKm.
/// - سليم: غير كده.
/// لو التذكير بالتاريخ والكيلومترات، بنختار الأسوأ فيهم.
abstract final class ReminderCalculator {
  /// موعد الصيانة الجاية للخطة (تاريخ و/أو كيلومترات).
  static ({DateTime? date, int? km}) dueFor(MaintenancePlanEntity plan) {
    final lastDate = plan.lastServiceDate;
    final months = plan.intervalMonths;
    final lastKm = plan.lastServiceKm;
    final interval = plan.intervalKm;
    return (
      date: (lastDate != null && months != null)
          ? addMonths(dateOnly(lastDate), months)
          : null,
      km: (lastKm != null && interval != null) ? lastKm + interval : null,
    );
  }

  static ReminderView compute({
    required ReminderEntity reminder,
    required MaintenancePlanEntity plan,
    required VehicleEntity vehicle,
    required DateTime now,
  }) {
    final dueDate = reminder.dueDate;
    final dueKm = reminder.dueKm;
    final daysLeft = dueDate == null ? null : daysBetween(now, dueDate);
    final kmLeft = dueKm == null ? null : dueKm - vehicle.odometerKm;

    final scores = <double>[
      if (daysLeft != null)
        daysLeft / (reminder.notifyBeforeDays <= 0 ? 1 : reminder.notifyBeforeDays),
      if (kmLeft != null)
        kmLeft / (reminder.notifyBeforeKm <= 0 ? 1 : reminder.notifyBeforeKm),
    ];
    final urgency = scores.isEmpty
        ? double.infinity
        : scores.reduce((a, b) => a < b ? a : b);

    final isLate = (daysLeft != null && daysLeft < 0) ||
        (kmLeft != null && kmLeft < 0);
    final isSoon = (daysLeft != null && daysLeft <= reminder.notifyBeforeDays) ||
        (kmLeft != null && kmLeft <= reminder.notifyBeforeKm);

    return ReminderView(
      reminder: reminder,
      plan: plan,
      vehicle: vehicle,
      status: isLate
          ? ReminderStatus.late
          : (isSoon ? ReminderStatus.soon : ReminderStatus.ok),
      urgency: urgency,
      daysLeft: daysLeft,
      kmLeft: kmLeft,
    );
  }

  /// بيربط التذكيرات بالخطط والعربيات (وبيتجاهل اللي ملهاش أصل) وبيرتّبها:
  /// المفعّلة الأول، وبعدها حسب الأولوية (المتأخر الأكثر تأخيراً أولاً).
  static List<ReminderView> computeAll({
    required List<ReminderEntity> reminders,
    required List<MaintenancePlanEntity> plans,
    required List<VehicleEntity> vehicles,
    required DateTime now,
  }) {
    final plansById = {for (final p in plans) p.id: p};
    final vehiclesById = {for (final v in vehicles) v.id: v};
    final views = <ReminderView>[];
    for (final reminder in reminders) {
      final plan = plansById[reminder.planId];
      final vehicle = vehiclesById[reminder.vehicleId];
      if (plan == null || vehicle == null) continue;
      views.add(
        compute(reminder: reminder, plan: plan, vehicle: vehicle, now: now),
      );
    }
    views.sort((a, b) {
      if (a.reminder.enabled != b.reminder.enabled) {
        return a.reminder.enabled ? -1 : 1;
      }
      return a.urgency.compareTo(b.urgency);
    });
    return views;
  }
}
