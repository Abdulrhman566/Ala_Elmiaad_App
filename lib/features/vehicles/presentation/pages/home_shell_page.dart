import 'package:ala_elmiaad_app/features/auth/presentaion/bloc/auth_bloc.dart';
import 'package:ala_elmiaad_app/features/auth/presentaion/widgets/language_swith_button.dart';
import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/sync_banner.dart';
import '../../../home/presentation/pages/dashboard_page.dart';
import '../../../maintenance/presentation/pages/history_page.dart';
import '../../../map/presentation/pages/map_page.dart';
import '../../../reminders/presentation/pages/reminders_page.dart';
import '../widgets/odometer_dialog.dart';

/// هيكل الرئيسية: 4 تابات (الرئيسية، السجل، التذكيرات، الخريطة) + زرار إضافة.
class HomeShellPage extends StatefulWidget {
  const HomeShellPage({super.key});

  @override
  State<HomeShellPage> createState() => _HomeShellPageState();
}

class _HomeShellPageState extends State<HomeShellPage> {
  int _index = 0;
  bool _mapOpened = false; // الخريطة بتتبني أول ما نفتحها (إذن الموقع بيتطلب وقتها)

  void _showAddMenu() {
    final l10n = context.l10n;
    final vehicle = context.read<VehiclesCubit>().state.active;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (vehicle != null) ...[
              ListTile(
                leading: const Icon(Icons.build_rounded),
                title: Text(l10n.logMaintenance),
                onTap: () {
                  Navigator.of(ctx).pop();
                  Navigator.of(context).pushNamed(Routes.logMaintenance);
                },
              ),
              ListTile(
                leading: const Icon(Icons.speed_rounded),
                title: Text(l10n.updateOdometer),
                onTap: () {
                  Navigator.of(ctx).pop();
                  showOdometerDialog(context, vehicle);
                },
              ),
            ],
            ListTile(
              leading: const Icon(Icons.directions_car_rounded),
              title: Text(l10n.addVehicle),
              onTap: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pushNamed(Routes.vehicleForm);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tabs = <({IconData icon, IconData selectedIcon, String label})>[
      (icon: Icons.home_outlined, selectedIcon: Icons.home_rounded, label: l10n.tabHome),
      (icon: Icons.history_outlined, selectedIcon: Icons.history_rounded, label: l10n.tabHistory),
      (icon: Icons.notifications_outlined, selectedIcon: Icons.notifications_rounded, label: l10n.tabReminders),
      (icon: Icons.map_outlined, selectedIcon: Icons.map_rounded, label: l10n.tabMap),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(tabs[_index].label),
        actions: [
          IconButton(
            tooltip: l10n.myGarage,
            icon: const Icon(Icons.garage_rounded),
            onPressed: () => Navigator.of(context).pushNamed(Routes.garage),
          ),
          IconButton(
            tooltip: l10n.maintenancePlans,
            icon: const Icon(Icons.event_repeat_rounded),
            onPressed: () => Navigator.of(context).pushNamed(Routes.plans),
          ),
          const LanguageSwitchButton(),
          IconButton(
            tooltip: l10n.logout,
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => context.read<AuthBloc>().add(const LogoutRequested()),
          ),
        ],
      ),
      body: Column(
        children: [
          const SyncBanner(),
          Expanded(
            child: IndexedStack(
              index: _index,
              children: [
                const DashboardPage(),
                const HistoryPage(),
                const RemindersPage(),
                _mapOpened ? const MapPage() : const SizedBox.shrink(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _index == 3
          ? null
          : FloatingActionButton(
              tooltip: l10n.addNew,
              onPressed: _showAddMenu,
              child: const Icon(Icons.add_rounded),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() {
          _index = i;
          if (i == 3) _mapOpened = true;
        }),
        destinations: [
          for (final t in tabs)
            NavigationDestination(
              icon: Icon(t.icon),
              selectedIcon: Icon(t.selectedIcon),
              label: t.label,
            ),
        ],
      ),
    );
  }
}
