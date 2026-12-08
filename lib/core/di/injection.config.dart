// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/data/datasources/auth_local_data_source.dart'
    as _i852;
import '../../features/auth/data/datasources/auth_remote_data_source.dart'
    as _i107;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/auth/domain/usecases/logout_usecase.dart' as _i48;
import '../../features/auth/domain/usecases/sign_up_usecase.dart' as _i860;
import '../../features/auth/domain/usecases/update_language_usecase.dart'
    as _i79;
import '../../features/auth/domain/usecases/watch_current_user_usecase.dart'
    as _i602;
import '../../features/auth/presentaion/bloc/auth_bloc.dart' as _i744;
import '../../features/maintenance/data/repositories/maintenance_entry_repository_imp.dart'
    as _i1046;
import '../../features/maintenance/data/repositories/maintenance_plan_repository_impl.dart'
    as _i635;
import '../../features/maintenance/domain/repositories/maintenance_entry_repository.dart'
    as _i110;
import '../../features/maintenance/domain/repositories/maintenance_plan_repository.dart'
    as _i60;
import '../../features/maintenance/domain/usecases/maintenance_usecases.dart'
    as _i496;
import '../../features/maintenance/presentation/cubit/maintenance_cubit.dart'
    as _i938;
import '../../features/maintenance/presentation/cubit/plans_cubit.dart'
    as _i432;
import '../../features/map/data/repositories/service_center_repository_impl.dart'
    as _i964;
import '../../features/map/domain/repositories/service_center_repository.dart'
    as _i454;
import '../../features/map/presentation/cubit/map_cubit.dart' as _i523;
import '../../features/reminders/data/notifications/local_reminder_notifier.dart'
    as _i176;
import '../../features/reminders/data/repositories/reminder_repository_impl.dart'
    as _i946;
import '../../features/reminders/domain/repositories/reminder_repository.dart'
    as _i488;
import '../../features/reminders/domain/services/reminder_notifier.dart'
    as _i1070;
import '../../features/reminders/domain/services/reminder_planner.dart'
    as _i887;
import '../../features/reminders/presentation/cubit/reminders_cubit.dart'
    as _i319;
import '../../features/vehicles/data/repositories/vehicle_repository_impl.dart'
    as _i651;
import '../../features/vehicles/domain/repositories/vehicle_repository.dart'
    as _i412;
import '../../features/vehicles/domain/usecases/vehicle_usecases.dart' as _i525;
import '../../features/vehicles/presentation/cubit/vehicle_cubit.dart' as _i534;
import '../locale/locale_cubit.dart' as _i877;
import '../locale/settings_store.dart' as _i346;
import '../session/session_provider.dart' as _i182;
import '../sync/sync_cubit.dart' as _i233;
import '../sync/sync_service.dart' as _i520;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i59.FirebaseAuth>(() => registerModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => registerModule.firestore);
    gh.lazySingleton<_i346.SettingsStore>(() => _i346.SettingsStore());
    gh.lazySingleton<_i1070.ReminderNotifier>(
      () => _i176.LocalReminderNotifier(gh<_i346.SettingsStore>()),
    );
    gh.lazySingleton<_i107.AuthRemoteDataSource>(
      () => _i107.AuthRemoteDataSourceImpl(
        gh<_i59.FirebaseAuth>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i852.AuthLocalDataSource>(
      () => _i852.AuthLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i877.LocaleCubit>(
      () => _i877.LocaleCubit(gh<_i346.SettingsStore>()),
    );
    gh.lazySingleton<_i488.ReminderRepository>(
      () => _i946.ReminderRepositoryImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i60.MaintenancePlanRepository>(
      () => _i635.MaintenancePlanRepositoryImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i887.ReminderPlanner>(
      () => _i887.ReminderPlanner(gh<_i488.ReminderRepository>()),
    );
    gh.lazySingleton<_i412.VehicleRepository>(
      () => _i651.VehicleRepositoryImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i525.UpdateOdometerUseCase>(
      () => _i525.UpdateOdometerUseCase(gh<_i412.VehicleRepository>()),
    );
    gh.lazySingleton<_i110.MaintenanceEntryRepository>(
      () =>
          _i1046.MaintenanceEntryRepositoryImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i454.ServiceCenterRepository>(
      () => _i964.ServiceCenterRepositoryImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i525.DeleteVehicleUseCase>(
      () => _i525.DeleteVehicleUseCase(
        gh<_i412.VehicleRepository>(),
        gh<_i110.MaintenanceEntryRepository>(),
        gh<_i60.MaintenancePlanRepository>(),
        gh<_i488.ReminderRepository>(),
      ),
    );
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i153.AuthRepositoryImpl(
        gh<_i107.AuthRemoteDataSource>(),
        gh<_i852.AuthLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i182.SessionProvider>(
      () => _i182.SessionProvider(
        gh<_i59.FirebaseAuth>(),
        gh<_i852.AuthLocalDataSource>(),
      ),
    );
    gh.factory<_i534.VehiclesCubit>(
      () => _i534.VehiclesCubit(
        gh<_i412.VehicleRepository>(),
        gh<_i182.SessionProvider>(),
        gh<_i346.SettingsStore>(),
        gh<_i525.UpdateOdometerUseCase>(),
        gh<_i525.DeleteVehicleUseCase>(),
      ),
    );
    gh.factory<_i319.RemindersCubit>(
      () => _i319.RemindersCubit(
        gh<_i412.VehicleRepository>(),
        gh<_i60.MaintenancePlanRepository>(),
        gh<_i488.ReminderRepository>(),
        gh<_i1070.ReminderNotifier>(),
        gh<_i346.SettingsStore>(),
        gh<_i182.SessionProvider>(),
      ),
    );
    gh.factory<_i523.MapCubit>(
      () => _i523.MapCubit(gh<_i454.ServiceCenterRepository>()),
    );
    gh.lazySingleton<_i520.SyncService>(
      () => _i520.SyncService(
        gh<_i412.VehicleRepository>(),
        gh<_i110.MaintenanceEntryRepository>(),
        gh<_i60.MaintenancePlanRepository>(),
        gh<_i488.ReminderRepository>(),
      ),
    );
    gh.factory<_i432.PlansCubit>(
      () => _i432.PlansCubit(
        gh<_i60.MaintenancePlanRepository>(),
        gh<_i887.ReminderPlanner>(),
        gh<_i182.SessionProvider>(),
      ),
    );
    gh.lazySingleton<_i496.SaveMaintenanceEntryUseCase>(
      () => _i496.SaveMaintenanceEntryUseCase(
        gh<_i110.MaintenanceEntryRepository>(),
        gh<_i412.VehicleRepository>(),
        gh<_i60.MaintenancePlanRepository>(),
        gh<_i887.ReminderPlanner>(),
      ),
    );
    gh.lazySingleton<_i496.DeleteMaintenanceEntryUseCase>(
      () => _i496.DeleteMaintenanceEntryUseCase(
        gh<_i110.MaintenanceEntryRepository>(),
        gh<_i412.VehicleRepository>(),
        gh<_i60.MaintenancePlanRepository>(),
        gh<_i887.ReminderPlanner>(),
      ),
    );
    gh.lazySingleton<_i188.LoginUseCase>(
      () => _i188.LoginUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i48.LogoutUseCase>(
      () => _i48.LogoutUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i860.SignUpUseCase>(
      () => _i860.SignUpUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i79.UpdateLanguageUseCase>(
      () => _i79.UpdateLanguageUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i602.WatchCurrentUserUseCase>(
      () => _i602.WatchCurrentUserUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i938.MaintenanceCubit>(
      () => _i938.MaintenanceCubit(
        gh<_i110.MaintenanceEntryRepository>(),
        gh<_i182.SessionProvider>(),
        gh<_i496.SaveMaintenanceEntryUseCase>(),
        gh<_i496.DeleteMaintenanceEntryUseCase>(),
      ),
    );
    gh.factory<_i233.SyncCubit>(
      () =>
          _i233.SyncCubit(gh<_i520.SyncService>(), gh<_i182.SessionProvider>()),
    );
    gh.factory<_i744.AuthBloc>(
      () => _i744.AuthBloc(
        gh<_i860.SignUpUseCase>(),
        gh<_i188.LoginUseCase>(),
        gh<_i48.LogoutUseCase>(),
        gh<_i602.WatchCurrentUserUseCase>(),
        gh<_i79.UpdateLanguageUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
