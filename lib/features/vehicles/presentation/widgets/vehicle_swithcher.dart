import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import 'vehicle_icon.dart';

/// بطاقة العربية النشطة. الضغط عليها بيفتح قايمة للتبديل بين العربيات.
class VehicleSwitcher extends StatelessWidget {
  const VehicleSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<VehiclesCubit>().state;
    final active = state.active;
    if (active == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      color: scheme.primaryContainer,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        onTap: () => _showSheet(context),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                child: Icon(active.type.icon),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      active.displayName,
                      style: Theme.of(context).textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${active.year} · ${context.fmt.km(active.odometerKm)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Tooltip(
                message: l10n.switchVehicle,
                child: const Icon(Icons.unfold_more_rounded),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSheet(BuildContext context) {
    final cubit = context.read<VehiclesCubit>();
    final l10n = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final v in cubit.state.vehicles)
              ListTile(
                leading: Icon(v.type.icon),
                title: Text(v.displayName),
                subtitle: Text('${v.year}'),
                trailing: v.id == cubit.state.activeId
                    ? const Icon(Icons.check_circle_rounded)
                    : null,
                onTap: () {
                  cubit.select(v.id);
                  Navigator.of(ctx).pop();
                },
              ),
            ListTile(
              leading: const Icon(Icons.garage_rounded),
              title: Text(l10n.myGarage),
              onTap: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pushNamed(Routes.garage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
