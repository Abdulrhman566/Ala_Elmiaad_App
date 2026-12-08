import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/category_labels.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../maintenance/presentation/pages/log_maintenance_page.dart';
import '../../../maintenance/presentation/widgets/category_ui.dart';
import '../../../vehicles/presentation/widgets/odometer_dialog.dart';
import '../../../vehicles/presentation/widgets/vehicle_icon.dart';
import '../../domain/entities/reminder_view.dart';
import '../cubit/reminders_cubit.dart';
import '../widgets/reminder_ui.dart';

/// تاب التذكيرات: مرتّبة بالأولوية، وتحديث العداد يدوياً بيعيد الحساب.
class RemindersPage extends StatefulWidget {
  const RemindersPage({super.key});

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  ReminderStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vehicles = context.watch<VehiclesCubit>().state;
    final reminders = context.watch<RemindersCubit>().state;
    final vehicle = vehicles.active;

    if (reminders.status == DataStatus.loading) return const LoadingView();
    if (reminders.status == DataStatus.failure) return const ErrorView();
    if (vehicle == null) {
      return EmptyView(
        icon: Icons.notifications_off_outlined,
        title: l10n.noVehiclesTitle,
        message: l10n.noVehiclesMessage,
        actionLabel: l10n.addVehicle,
        onAction: () => Navigator.of(context).pushNamed(Routes.vehicleForm),
      );
    }

    final all = reminders.forVehicle(vehicle.id);
    final shown =
        all.where((v) => _filter == null || v.status == _filter).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 96),
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: ListTile(
            leading: Icon(vehicle.type.icon),
            title: Text(vehicle.displayName),
            subtitle: Text(l10n.odometerNow(context.fmt.km(vehicle.odometerKm))),
            trailing: FilledButton.tonalIcon(
              style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
              onPressed: () => showOdometerDialog(context, vehicle),
              icon: const Icon(Icons.speed_rounded),
              label: Text(l10n.update),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            ChoiceChip(
              label: Text(l10n.allCategories),
              selected: _filter == null,
              onSelected: (_) => setState(() => _filter = null),
            ),
            for (final s in ReminderStatus.values.reversed)
              ChoiceChip(
                avatar: Icon(s.icon, size: 18, color: s.color),
                label: Text(s.label(context)),
                selected: _filter == s,
                onSelected: (_) => setState(() => _filter = s),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        if (all.isEmpty)
          SizedBox(
            height: 320,
            child: EmptyView(
              icon: Icons.notifications_none_rounded,
              title: l10n.noRemindersTitle,
              message: l10n.noRemindersMessage,
              actionLabel: l10n.maintenancePlans,
              onAction: () => Navigator.of(context).pushNamed(Routes.plans),
            ),
          )
        else if (shown.isEmpty)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Center(child: Text(l10n.noRemindersInFilter)),
          ),
        for (final v in shown) _ReminderTile(view: v),
      ],
    );
  }
}

class _ReminderTile extends StatelessWidget {
  const _ReminderTile({required this.view});

  final ReminderView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final enabled = view.reminder.enabled;
    return Opacity(
      opacity: enabled ? 1 : 0.55,
      child: Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: view.status.color.withValues(alpha: 0.18),
                    foregroundColor: view.status.color,
                    child: Icon(view.plan.category.icon),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(view.plan.category.label(l10n),
                            style: Theme.of(context).textTheme.titleSmall),
                        Text(remainingText(context, view),
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                  if (enabled) StatusChip(status: view.status),
                ],
              ),
              Row(
                children: [
                  Switch(
                    value: enabled,
                    onChanged: (value) async {
                      final cubit = context.read<RemindersCubit>();
                      final result = await cubit.setEnabled(view, value);
                      if (!context.mounted) return;
                      handleResult(context, result);
                    },
                  ),
                  Text(l10n.reminderOn),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).pushNamed(
                      Routes.logMaintenance,
                      arguments: LogMaintenanceArgs(
                        vehicleId: view.vehicle.id,
                        category: view.plan.category,
                      ),
                    ),
                    icon: const Icon(Icons.done_all_rounded),
                    label: Text(l10n.markDone),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
