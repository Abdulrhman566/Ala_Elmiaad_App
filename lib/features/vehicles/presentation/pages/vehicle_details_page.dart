import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../../maintenance/domain/services/maintenance_stats.dart';
import '../../../maintenance/presentation/cubit/maintenance_cubit.dart';
import '../../../maintenance/presentation/cubit/plans_cubit.dart';
import '../../../reminders/domain/entities/reminder_view.dart';
import '../../../reminders/presentation/cubit/reminders_cubit.dart';
import '../widgets/odometer_dialog.dart';
import '../widgets/vehicle_icon.dart';

class VehicleDetailsPage extends StatelessWidget {
  const VehicleDetailsPage({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final vehicles = context.watch<VehiclesCubit>().state;
    final matches = vehicles.vehicles.where((v) => v.id == vehicleId);
    if (matches.isEmpty) {
      return Scaffold(appBar: AppBar(), body: const SizedBox.shrink());
    }
    final vehicle = matches.first;
    final entries = context
        .watch<MaintenanceCubit>()
        .state
        .entries
        .where((e) => e.vehicleId == vehicleId)
        .toList();
    final plans = context.watch<PlansCubit>().forVehicle(vehicleId);
    final reminders = context.watch<RemindersCubit>().state;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(vehicle.displayName),
        actions: [
          IconButton(
            tooltip: l10n.edit,
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => Navigator.of(context)
                .pushNamed(Routes.vehicleForm, arguments: vehicle),
          ),
          IconButton(
            tooltip: l10n.delete,
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () async {
              final cubit = context.read<VehiclesCubit>();
              final ok = await confirmDialog(
                context,
                title: l10n.deleteVehicleTitle,
                message: l10n.deleteVehicleMessage(vehicle.displayName),
                confirmLabel: l10n.delete,
              );
              if (!ok || !context.mounted) return;
              final result = await cubit.delete(vehicle);
              if (context.mounted && handleResult(context, result)) {
                Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(vehicle.type.icon, size: 40),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(vehicle.displayName, style: theme.textTheme.titleLarge),
                          Text('${vehicle.typeLabel(context)} · ${vehicle.year}'),
                          if (vehicle.plate != null) Text(vehicle.plate!),
                        ],
                      ),
                    ),
                  ]),
                  const Divider(height: AppSpacing.lg),
                  Text(l10n.currentOdometer, style: theme.textTheme.bodySmall),
                  Text(fmt.km(vehicle.odometerKm), style: theme.textTheme.headlineSmall),
                  const SizedBox(height: AppSpacing.sm),
                  OutlinedButton.icon(
                    onPressed: () => showOdometerDialog(context, vehicle),
                    icon: const Icon(Icons.speed_rounded),
                    label: Text(l10n.updateOdometer),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(children: [
            _Stat(label: l10n.statRecords, value: fmt.number(entries.length)),
            _Stat(label: l10n.statPlans, value: fmt.number(plans.length)),
            _Stat(
              label: l10n.statTotalCost,
              value: fmt.money(MaintenanceStats.total(entries)),
            ),
          ]),
          const SizedBox(height: AppSpacing.md),
          Text(l10n.statusSummary, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Row(children: [
            _Stat(
              label: l10n.statusLate,
              value: fmt.number(reminders.count(vehicleId, ReminderStatus.late)),
            ),
            _Stat(
              label: l10n.statusSoon,
              value: fmt.number(reminders.count(vehicleId, ReminderStatus.soon)),
            ),
            _Stat(
              label: l10n.statusOk,
              value: fmt.number(reminders.count(vehicleId, ReminderStatus.ok)),
            ),
          ]),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: () {
              context.read<VehiclesCubit>().select(vehicleId);
              Navigator.of(context).pushNamed(Routes.logMaintenance);
            },
            icon: const Icon(Icons.build_rounded),
            label: Text(l10n.logMaintenance),
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton.icon(
            onPressed: () {
              context.read<VehiclesCubit>().select(vehicleId);
              Navigator.of(context).pushNamed(Routes.plans);
            },
            icon: const Icon(Icons.event_repeat_rounded),
            label: Text(l10n.maintenancePlans),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              Text(value, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(label,
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
