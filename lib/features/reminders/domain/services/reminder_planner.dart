import 'package:ala_elmiaad_app/features/reminders/domain/services/reminder_claculator.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/utils/id_generator.dart';
import '../../../maintenance/domain/entities/maintenance_plan_entity.dart';
import '../entities/reminder_entity.dart';
import '../repositories/reminder_repository.dart';

/// بيحافظ على تذكير واحد لكل خطة (id التذكير = id الخطة).
/// بيتنده عليه لما الخطة تتغير أو لما صيانة تتسجّل.
@lazySingleton
class ReminderPlanner {
  ReminderPlanner(this._reminders);

  final ReminderRepository _reminders;

  Future<void> rebuildForPlan(MaintenancePlanEntity plan) async {
    final due = ReminderCalculator.dueFor(plan);
    if (due.date == null && due.km == null) {
      await _reminders.delete(plan.id);
      return;
    }
    final existing = _reminders.find(plan.id);
    await _reminders.save(
      ReminderEntity(
        id: plan.id,
        userId: plan.userId,
        vehicleId: plan.vehicleId,
        planId: plan.id,
        notificationId: existing?.notificationId ?? IdGenerator.stableInt(plan.id),
        enabled: existing?.enabled ?? true,
        dueDate: due.date,
        dueKm: due.km,
        notifyBeforeDays: existing?.notifyBeforeDays ?? 7,
        notifyBeforeKm: existing?.notifyBeforeKm ?? 500,
        createdAt: existing?.createdAt ?? DateTime.now(),
      ),
    );
  }

  Future<void> removeForPlan(String planId) async {
    await _reminders.delete(planId);
  }
}
