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
import '../../../vehicles/presentation/widgets/vehicle_icon.dart';
import '../../domain/entities/maintenance_plan_entity.dart';
import '../cubit/plans_cubit.dart';
import '../widgets/category_ui.dart';
import 'plan_form_page.dart';

/// خطط الصيانة للعربية النشطة (كل كام كم أو كل كام شهر) + قوالب جاهزة.
class PlansPage extends StatelessWidget {
  const PlansPage({super.key});

  String _interval(BuildContext context, MaintenancePlanEntity p) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return [
      if (p.intervalKm != null) l10n.everyKm(fmt.number(p.intervalKm!)),
      if (p.intervalMonths != null) l10n.everyMonths(p.intervalMonths!),
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vehicle = context.watch<VehiclesCubit>().state.active;
    final plansState = context.watch<PlansCubit>().state;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.maintenancePlans)),
      floatingActionButton: vehicle == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).pushNamed(
                Routes.planForm,
                arguments: PlanFormArgs(vehicleId: vehicle.id),
              ),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addPlan),
            ),
      body: Builder(
        builder: (context) {
          if (vehicle == null) {
            return EmptyView(
              icon: Icons.event_repeat_rounded,
              title: l10n.noVehiclesTitle,
              message: l10n.noVehiclesMessage,
            );
          }
          if (plansState.status == DataStatus.loading) return const LoadingView();
          if (plansState.status == DataStatus.failure) return const ErrorView();
          final plans = context.read<PlansCubit>().forVehicle(vehicle.id)
            ..sort((a, b) => a.category.index.compareTo(b.category.index));

          return ListView(
            padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 96),
            children: [
              Row(children: [
                Icon(vehicle.type.icon),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(vehicle.displayName,
                      style: Theme.of(context).textTheme.titleMedium),
                ),
              ]),
              const SizedBox(height: AppSpacing.md),
              Card(
                margin: EdgeInsets.zero,
                child: ListTile(
                  leading: const Icon(Icons.auto_awesome_rounded),
                  title: Text(l10n.applyTemplates),
                  subtitle: Text(l10n.applyTemplatesHint),
                  onTap: () async {
                    await context.read<PlansCubit>().applyTemplates(vehicle);
                    if (context.mounted) context.showMessage(l10n.templatesApplied);
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (plans.isEmpty)
                SizedBox(
                  height: 260,
                  child: EmptyView(
                    icon: Icons.event_repeat_rounded,
                    title: l10n.noPlansTitle,
                    message: l10n.noPlansMessage,
                  ),
                ),
              for (final p in plans)
                Card(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: ListTile(
                    leading: CircleAvatar(child: Icon(p.category.icon)),
                    title: Text(p.category.label(l10n)),
                    subtitle: Text(_interval(context, p)),
                    onTap: () => Navigator.of(context).pushNamed(
                      Routes.planForm,
                      arguments: PlanFormArgs(vehicleId: vehicle.id, plan: p),
                    ),
                    trailing: IconButton(
                      tooltip: l10n.delete,
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () async {
                        final cubit = context.read<PlansCubit>();
                        final ok = await confirmDialog(
                          context,
                          title: l10n.deletePlanTitle,
                          message: l10n.deletePlanMessage(p.category.label(l10n)),
                          confirmLabel: l10n.delete,
                        );
                        if (!ok) return;
                        final result = await cubit.delete(p);
                        if (context.mounted) handleResult(context, result);
                      },
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
