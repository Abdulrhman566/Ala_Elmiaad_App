import 'package:ala_elmiaad_app/features/auth/presentaion/pages/auth_gate.dart';
import 'package:ala_elmiaad_app/features/auth/presentaion/pages/login_page.dart';
import 'package:ala_elmiaad_app/features/auth/presentaion/pages/signup_page.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/maintenance/presentation/pages/log_maintenance_page.dart';
import '../../features/maintenance/presentation/pages/plan_form_page.dart';
import '../../features/maintenance/presentation/pages/plans_page.dart';
import '../../features/vehicles/domain/entities/vehicle_entity.dart';
import '../../features/vehicles/presentation/pages/garage_page.dart';
import '../../features/vehicles/presentation/pages/vehicle_details_page.dart';
import '../../features/vehicles/presentation/pages/vehicle_form_page.dart';
import 'routes.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    final Widget page = switch (settings.name) {
      Routes.login => const LoginPage(),
      Routes.signup => const SignupPage(),
      Routes.garage => const GaragePage(),
      Routes.vehicleForm => VehicleFormPage(
        vehicle: args is VehicleEntity ? args : null,
      ),
      Routes.vehicleDetails => VehicleDetailsPage(vehicleId: args as String),
      Routes.logMaintenance => LogMaintenancePage(
        args: args is LogMaintenanceArgs ? args : const LogMaintenanceArgs(),
      ),
      Routes.plans => const PlansPage(),
      Routes.planForm => PlanFormPage(args: args as PlanFormArgs),
      _ => const AuthGate(),
    };
    return MaterialPageRoute<void>(builder: (_) => page, settings: settings);
  }
}
