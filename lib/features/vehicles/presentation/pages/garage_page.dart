import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/sync_banner.dart';
import '../widgets/vehicle_icon.dart';

/// "الجراج": كل العربيات، التبديل بينها، وإضافة عربية.
class GaragePage extends StatelessWidget {
  const GaragePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.myGarage)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed(Routes.vehicleForm),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addVehicle),
      ),
      body: Column(
        children: [
          const SyncBanner(),
          Expanded(
            child: BlocBuilder<VehiclesCubit, VehiclesState>(
              builder: (context, state) {
                if (state.status == DataStatus.loading) return const LoadingView();
                if (state.status == DataStatus.failure) return const ErrorView();
                if (state.vehicles.isEmpty) {
                  return EmptyView(
                    icon: Icons.garage_rounded,
                    title: l10n.noVehiclesTitle,
                    message: l10n.noVehiclesMessage,
                    actionLabel: l10n.addVehicle,
                    onAction: () =>
                        Navigator.of(context).pushNamed(Routes.vehicleForm),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md, AppSpacing.md, AppSpacing.md, 96,
                  ),
                  itemCount: state.vehicles.length,
                  separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, i) {
                    final v = state.vehicles[i];
                    final isActive = v.id == state.activeId;
                    return Card(
                      margin: EdgeInsets.zero,
                      child: ListTile(
                        minVerticalPadding: AppSpacing.md,
                        leading: CircleAvatar(child: Icon(v.type.icon)),
                        title: Text(v.displayName),
                        subtitle: Text(
                          '${v.year} · ${context.fmt.km(v.odometerKm)}'
                          '${v.plate == null ? '' : ' · ${v.plate}'}',
                        ),
                        trailing: isActive
                            ? Chip(label: Text(l10n.activeVehicle))
                            : TextButton(
                                onPressed: () =>
                                    context.read<VehiclesCubit>().select(v.id),
                                child: Text(l10n.makeActive),
                              ),
                        onTap: () => Navigator.of(context)
                            .pushNamed(Routes.vehicleDetails, arguments: v.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
