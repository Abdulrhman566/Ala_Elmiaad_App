import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../../domain/entities/service_center_entity.dart';
import '../cubit/map_cubit.dart';

/// تاب الخريطة: دبابيس مراكز الصيانة، Bottom sheet بالتفاصيل،
/// وبحث يدوي لو إذن الموقع مرفوض. (OpenStreetMap عن طريق flutter_map)
class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  static final LatLng _cairo = LatLng(30.0444, 31.2357);
  final MapController _controller = MapController();
  final TextEditingController _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<MapCubit>().requestLocation();
  }

  @override
  void dispose() {
    _search.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _focus(ServiceCenterEntity c) {
    context.read<MapCubit>().select(c.id);
    _controller.move(LatLng(c.latitude, c.longitude), 14);
    _showSheet(c);
  }

  void _showSheet(ServiceCenterEntity c) {
    final l10n = context.l10n;
    final distance = context.read<MapCubit>().state.distanceTo(c);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(c.name, style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              _InfoRow(icon: Icons.place_rounded, text: c.address),
              if (c.phone != null)
                _InfoRow(
                  icon: Icons.phone_rounded,
                  text: c.phone!,
                  selectable: true,
                ),
              if (distance != null)
                _InfoRow(
                  icon: Icons.near_me_rounded,
                  text: l10n.distanceKm((distance / 1000).toStringAsFixed(1)),
                ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  if (c.supportsCars)
                    Chip(
                      avatar: const Icon(
                        Icons.directions_car_rounded,
                        size: 18,
                      ),
                      label: Text(l10n.vehicleCar),
                    ),
                  if (c.supportsMotorcycles)
                    Chip(
                      avatar: const Icon(Icons.two_wheeler_rounded, size: 18),
                      label: Text(l10n.vehicleMotorcycle),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        if (state.status == DataStatus.loading) return const LoadingView();
        if (state.status == DataStatus.failure) {
          return ErrorView(onRetry: () => context.read<MapCubit>().retryLoad());
        }
        final cubit = context.read<MapCubit>();
        final visible = state.visible;
        final granted = state.access == LocationAccess.granted;
        final primary = Theme.of(context).colorScheme.primary;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                0,
              ),
              child: TextField(
                controller: _search,
                onChanged: cubit.setQuery,
                decoration: InputDecoration(
                  hintText: l10n.searchCenters,
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radius),
                  ),
                  suffixIcon: state.query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _search.clear();
                            cubit.setQuery('');
                          },
                        ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  FilterChip(
                    avatar: const Icon(Icons.directions_car_rounded, size: 18),
                    label: Text(l10n.vehicleCar),
                    selected: state.type == VehicleType.car,
                    onSelected: (v) =>
                        cubit.setType(v ? VehicleType.car : null),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  FilterChip(
                    avatar: const Icon(Icons.two_wheeler_rounded, size: 18),
                    label: Text(l10n.vehicleMotorcycle),
                    selected: state.type == VehicleType.motorcycle,
                    onSelected: (v) =>
                        cubit.setType(v ? VehicleType.motorcycle : null),
                  ),
                ],
              ),
            ),
            if (!granted) _PermissionCard(state: state),
            Expanded(
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: _controller,
                    options: MapOptions(initialCenter: _cairo, initialZoom: 10),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        // غيّره لـ applicationId الحقيقي بتاعك
                        userAgentPackageName: 'com.example.ala_elmiaad',
                      ),
                      MarkerLayer(
                        markers: [
                          if (state.hasPosition)
                            Marker(
                              point: LatLng(state.userLat!, state.userLng!),
                              width: 24,
                              height: 24,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      blurRadius: 6,
                                      color: Colors.black38,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          for (final c in visible)
                            Marker(
                              point: LatLng(c.latitude, c.longitude),
                              width: 44,
                              height: 44,
                              child: GestureDetector(
                                onTap: () => _focus(c),
                                child: Icon(
                                  Icons.location_on,
                                  size: 44,
                                  color: primary,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const RichAttributionWidget(
                        attributions: [
                          TextSourceAttribution('© OpenStreetMap contributors'),
                        ],
                      ),
                    ],
                  ),
                  if (granted && state.hasPosition)
                    Positioned(
                      right: AppSpacing.md,
                      top: AppSpacing.md,
                      child: FloatingActionButton.small(
                        heroTag: 'my_location',
                        onPressed: () => _controller.move(
                          LatLng(state.userLat!, state.userLng!),
                          14,
                        ),
                        child: const Icon(Icons.my_location_rounded),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: 112,
              child: visible.isEmpty
                  ? Center(child: Text(l10n.noCentersFound))
                  : ListView.separated(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      scrollDirection: Axis.horizontal,
                      itemCount: visible.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: AppSpacing.sm),
                      itemBuilder: (context, i) {
                        final c = visible[i];
                        final d = state.distanceTo(c);
                        return SizedBox(
                          width: 240,
                          child: Card(
                            margin: EdgeInsets.zero,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radius,
                              ),
                              onTap: () => _focus(c),
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.sm),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      c.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall,
                                    ),
                                    Text(
                                      c.address,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall,
                                    ),
                                    if (d != null)
                                      Text(
                                        l10n.distanceKm(
                                          (d / 1000).toStringAsFixed(1),
                                        ),
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.text,
    this.selectable = false,
  });

  final IconData icon;
  final String text;
  final bool selectable;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: selectable ? SelectableText(text) : Text(text)),
      ],
    ),
  );
}

/// بديل الموقع: شرح + زرار إعادة المحاولة/فتح الإعدادات. البحث اليدوي فوق شغال دايماً.
class _PermissionCard extends StatelessWidget {
  const _PermissionCard({required this.state});

  final MapState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<MapCubit>();
    final (message, actionLabel, action) = switch (state.access) {
      LocationAccess.deniedForever => (
        l10n.locationDeniedForever,
        l10n.openSettings,
        cubit.openAppSettings,
      ),
      LocationAccess.serviceDisabled => (
        l10n.locationServiceOff,
        l10n.openSettings,
        cubit.openLocationSettings,
      ),
      _ => (l10n.locationDenied, l10n.allowLocation, cubit.requestLocation),
    };
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Card(
        margin: EdgeInsets.zero,
        color: Theme.of(context).colorScheme.secondaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              const Icon(Icons.location_off_rounded),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              TextButton(onPressed: action, child: Text(actionLabel)),
            ],
          ),
        ),
      ),
    );
  }
}
