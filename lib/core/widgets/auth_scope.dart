import 'dart:async';

import 'package:ala_elmiaad_app/features/auth/presentaion/bloc/auth_bloc.dart';
import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/maintenance/presentation/cubit/maintenance_cubit.dart';
import '../../features/maintenance/presentation/cubit/plans_cubit.dart';
import '../../features/maintenance/presentation/pages/log_maintenance_page.dart';
import '../../features/map/presentation/cubit/map_cubit.dart';
import '../../features/reminders/domain/services/reminder_notifier.dart';
import '../../features/reminders/presentation/cubit/reminders_cubit.dart';
import '../di/injection.dart';
import '../locale/locale_cubit.dart';
import '../router/app_navigator.dart';
import '../router/routes.dart';
import '../sync/sync_cubit.dart';

/// بيوفّر الـ cubits الخاصة بالمستخدم المسجّل فوق الـ Navigator (علشان كل
/// الشاشات المفتوحة بـ pushNamed تشوفها)، وبيتعامل مع ضغطات الإشعارات.
/// لما المستخدم يتغيّر (أو يسجّل خروج) الـ cubits بتتقفل وتتبني من جديد.
class AuthScope extends StatelessWidget {
  const AuthScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) =>
          current is AuthAuthenticated || current is AuthUnauthenticated,
      builder: (context, state) {
        if (state is! AuthAuthenticated) return child;
        return MultiBlocProvider(
          key: ValueKey(state.user.uid),
          providers: [
            BlocProvider<VehiclesCubit>(create: (_) => getIt<VehiclesCubit>()),
            BlocProvider<MaintenanceCubit>(create: (_) => getIt<MaintenanceCubit>()),
            BlocProvider<PlansCubit>(create: (_) => getIt<PlansCubit>()),
            BlocProvider<RemindersCubit>(create: (_) => getIt<RemindersCubit>()),
            BlocProvider<SyncCubit>(create: (_) => getIt<SyncCubit>()),
            BlocProvider<MapCubit>(create: (_) => getIt<MapCubit>()),
          ],
          child: _ScopeEffects(child: child),
        );
      },
    );
  }
}

class _ScopeEffects extends StatefulWidget {
  const _ScopeEffects({required this.child});

  final Widget child;

  @override
  State<_ScopeEffects> createState() => _ScopeEffectsState();
}

class _ScopeEffectsState extends State<_ScopeEffects> with WidgetsBindingObserver {
  StreamSubscription<NotificationCommand>? _commands;
  final ReminderNotifier _notifier = getIt<ReminderNotifier>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _commands = _notifier.commands.listen(_handle);
    unawaited(_notifier.requestPermission());
    // لو التطبيق اتفتح من إشعار (كان مقفول).
    final launch = _notifier.takeLaunchCommand();
    if (launch != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _handle(launch));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _commands?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !mounted) return;
    // الأيام ممكن تكون عدّت، والنت ممكن يكون رجع.
    context.read<RemindersCubit>().refresh();
    context.read<SyncCubit>().syncNow();
  }

  void _handle(NotificationCommand command) {
    if (!mounted) return;
    final reminders = context.read<RemindersCubit>();
    switch (command.type) {
      case NotificationCommandType.snooze:
        unawaited(reminders.snooze(command.reminderId));
      case NotificationCommandType.done:
        final matches =
            reminders.state.views.where((v) => v.reminder.id == command.reminderId);
        if (matches.isEmpty) return;
        final view = matches.first;
        appNavigatorKey.currentState?.pushNamed(
          Routes.logMaintenance,
          arguments: LogMaintenanceArgs(
            vehicleId: view.vehicle.id,
            category: view.plan.category,
          ),
        );
      case NotificationCommandType.open:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocaleCubit, Locale>(
      // لغة التطبيق اتغيّرت: نعيد جدولة الإشعارات بنصوص اللغة الجديدة.
      listener: (context, _) => context.read<RemindersCubit>().resyncNotifications(),
      child: widget.child,
    );
  }
}
