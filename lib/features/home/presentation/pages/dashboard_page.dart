import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:ala_elmiaad_app/features/vehicles/presentation/widgets/vehicle_swithcher.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/category_labels.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../maintenance/domain/services/maintenance_stats.dart';
import '../../../maintenance/presentation/cubit/maintenance_cubit.dart';
import '../../../maintenance/presentation/widgets/category_ui.dart';
import '../../../reminders/domain/entities/reminder_view.dart';
import '../../../reminders/presentation/cubit/reminders_cubit.dart';
import '../../../reminders/presentation/widgets/reminder_ui.dart';
import '../../../vehicles/presentation/widgets/odometer_dialog.dart';

/// الرئيسية: العربية النشطة، كروت الحالة (متأخر/قريب/سليم)، أقرب تذكيرات، وتكلفة الشهر.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final theme = Theme.of(context);
    final vehicles = context.watch<VehiclesCubit>().state;
    final reminders = context.watch<RemindersCubit>().state;
    final maintenance = context.watch<MaintenanceCubit>().state;

    if (vehicles.status == DataStatus.loading) return const LoadingView();
    if (vehicles.status == DataStatus.failure) return const ErrorView();
    final vehicle = vehicles.active;
    if (vehicle == null) {
      return EmptyView(
        icon: Icons.directions_car_filled_outlined,
        title: l10n.noVehiclesTitle,
        message: l10n.noVehiclesMessage,
        actionLabel: l10n.addVehicle,
        onAction: () => Navigator.of(context).pushNamed(Routes.vehicleForm),
      );
    }

    final entries =
        maintenance.entries.where((e) => e.vehicleId == vehicle.id).toList();
    final latest = MaintenanceStats.latest(entries);
    final monthCost = MaintenanceStats.totalForMonth(entries, DateTime.now());
    final upcoming = reminders
        .forVehicle(vehicle.id)
        .where((v) => v.reminder.enabled)
        .take(3)
        .toList();

    return RefreshIndicator(
      onRefresh: () async => context.read<RemindersCubit>().refresh(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 96),
        children: [
          const VehicleSwitcher(),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              for (final s in ReminderStatus.values.reversed)
                Expanded(
                  child: Card(
                    margin: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.md,
                        horizontal: AppSpacing.sm,
                      ),
                      child: Column(
                        children: [
                          Icon(s.icon, color: s.color, size: 30),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            fmt.number(reminders.count(vehicle.id, s)),
                            style: theme.textTheme.headlineSmall,
                          ),
                          Text(s.label(context), style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Card(
                  margin: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                  child: ListTile(
                    title: Text(l10n.currentOdometer),
                    subtitle: Text(fmt.km(vehicle.odometerKm),
                        style: theme.textTheme.titleMedium),
                    trailing: IconButton(
                      tooltip: l10n.updateOdometer,
                      icon: const Icon(Icons.edit_rounded),
                      onPressed: () => showOdometerDialog(context, vehicle),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  child: ListTile(
                    title: Text(l10n.thisMonthCost),
                    subtitle: Text(fmt.money(monthCost),
                        style: theme.textTheme.titleMedium),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.upcomingMaintenance, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          if (upcoming.isEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.event_repeat_rounded),
                title: Text(l10n.noRemindersTitle),
                subtitle: Text(l10n.noRemindersMessage),
                onTap: () => Navigator.of(context).pushNamed(Routes.plans),
              ),
            ),
          for (final v in upcoming)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: v.status.color.withValues(alpha: 0.18),
                  foregroundColor: v.status.color,
                  child: Icon(v.plan.category.icon),
                ),
                title: Text(v.plan.category.label(l10n)),
                subtitle: Text(remainingText(context, v)),
                trailing: StatusChip(status: v.status),
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.lastMaintenance, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: latest == null
                ? ListTile(
                    leading: const Icon(Icons.build_circle_outlined),
                    title: Text(l10n.noHistoryTitle),
                    onTap: () => Navigator.of(context).pushNamed(Routes.logMaintenance),
                  )
                : ListTile(
                    leading: CircleAvatar(child: Icon(latest.category.icon)),
                    title: Text(latest.category.label(l10n)),
                    subtitle:
                        Text('${fmt.date(latest.date)} · ${fmt.km(latest.odometerKm)}'),
                    trailing: Text(fmt.money(latest.cost)),
                  ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed(Routes.plans),
                  icon: const Icon(Icons.event_repeat_rounded),
                  label: Text(l10n.maintenancePlans),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed(
                    Routes.vehicleDetails,
                    arguments: vehicle.id,
                  ),
                  icon: const Icon(Icons.info_outline_rounded),
                  label: Text(l10n.vehicleDetails),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
