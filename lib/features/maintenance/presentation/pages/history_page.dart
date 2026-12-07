import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/category_labels.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/maintenance_entry_entity.dart';
import '../../domain/services/maintenance_stats.dart';
import '../cubit/maintenance_cubit.dart';
import '../widgets/category_ui.dart';
import 'log_maintenance_page.dart';

/// تاب السجل: فلاتر، إجمالي، إجمالي كل شهر، وتعديل ومسح.
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  String _periodLabel(HistoryPeriod p, BuildContext context) {
    final l10n = context.l10n;
    return switch (p) {
      HistoryPeriod.all => l10n.periodAll,
      HistoryPeriod.thisMonth => l10n.periodThisMonth,
      HistoryPeriod.last3Months => l10n.periodLast3Months,
      HistoryPeriod.thisYear => l10n.periodThisYear,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final theme = Theme.of(context);
    final maintenance = context.watch<MaintenanceCubit>().state;
    final vehicles = context.watch<VehiclesCubit>().state;

    if (maintenance.status == DataStatus.loading) return const LoadingView();
    if (maintenance.status == DataStatus.failure) return const ErrorView();
    if (vehicles.vehicles.isEmpty) {
      return EmptyView(
        icon: Icons.history_rounded,
        title: l10n.noVehiclesTitle,
        message: l10n.noVehiclesMessage,
        actionLabel: l10n.addVehicle,
        onAction: () => Navigator.of(context).pushNamed(Routes.vehicleForm),
      );
    }

    final filter = maintenance.filter;
    final cubit = context.read<MaintenanceCubit>();
    final filtered = MaintenanceStats.filter(
      maintenance.entries,
      vehicleId: filter.allVehicles ? null : vehicles.activeId,
      category: filter.category,
      period: filter.period,
      now: DateTime.now(),
    );
    final months = MaintenanceStats.monthlyTotals(filtered);
    final byMonth = <DateTime, List<MaintenanceEntryEntity>>{};
    for (final e in filtered) {
      byMonth.putIfAbsent(DateTime(e.date.year, e.date.month), () => []).add(e);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 96),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                label: Text(l10n.allVehicles),
                selected: filter.allVehicles,
                onSelected: cubit.setAllVehicles,
              ),
              const SizedBox(width: AppSpacing.sm),
              for (final p in HistoryPeriod.values) ...[
                ChoiceChip(
                  label: Text(_periodLabel(p, context)),
                  selected: filter.period == p,
                  onSelected: (_) => cubit.setPeriod(p),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: Text(l10n.allCategories),
                selected: filter.category == null,
                onSelected: (_) => cubit.setCategory(null),
              ),
              for (final c in MaintenanceCategory.values) ...[
                const SizedBox(width: AppSpacing.sm),
                ChoiceChip(
                  label: Text(c.label(l10n)),
                  selected: filter.category == c,
                  onSelected: (_) => cubit.setCategory(c),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Card(
          margin: EdgeInsets.zero,
          color: theme.colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.totalCost, style: theme.textTheme.bodySmall),
                      Text(fmt.money(MaintenanceStats.total(filtered)),
                          style: theme.textTheme.headlineSmall),
                    ],
                  ),
                ),
                Text(l10n.recordsCount(filtered.length)),
              ],
            ),
          ),
        ),
        if (filtered.isEmpty)
          SizedBox(
            height: 320,
            child: EmptyView(
              icon: Icons.build_circle_outlined,
              title: l10n.noHistoryTitle,
              message: l10n.noHistoryMessage,
              actionLabel: l10n.logMaintenance,
              onAction: () => Navigator.of(context).pushNamed(Routes.logMaintenance),
            ),
          ),
        for (final total in months) ...[
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.md, bottom: AppSpacing.xs),
            child: Row(
              children: [
                Expanded(
                  child: Text(fmt.monthYear(total.month),
                      style: theme.textTheme.titleSmall),
                ),
                Text(fmt.money(total.total), style: theme.textTheme.titleSmall),
              ],
            ),
          ),
          for (final e in byMonth[total.month] ?? const <MaintenanceEntryEntity>[])
            _EntryTile(entry: e),
        ],
      ],
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry});

  final MaintenanceEntryEntity entry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        leading: CircleAvatar(child: Icon(entry.category.icon)),
        title: Text(entry.category.label(l10n)),
        subtitle: Text(
          '${fmt.date(entry.date)} · ${fmt.km(entry.odometerKm)}'
          '${entry.notes == null ? '' : '\n${entry.notes}'}',
        ),
        isThreeLine: entry.notes != null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(fmt.money(entry.cost), style: Theme.of(context).textTheme.titleSmall),
            PopupMenuButton<String>(
              onSelected: (value) async {
                if (value == 'edit') {
                  await Navigator.of(context).pushNamed(
                    Routes.logMaintenance,
                    arguments: LogMaintenanceArgs(entry: entry),
                  );
                } else {
                  final cubit = context.read<MaintenanceCubit>();
                  final ok = await confirmDialog(
                    context,
                    title: l10n.deleteRecordTitle,
                    message: l10n.deleteRecordMessage,
                    confirmLabel: l10n.delete,
                  );
                  if (!ok) return;
                  final result = await cubit.delete(entry);
                  if (context.mounted) handleResult(context, result);
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
                PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
