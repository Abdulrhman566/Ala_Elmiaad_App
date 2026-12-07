import 'package:ala_elmiaad_app/features/maintenance/data/models/maintenance_paln_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/auth/data/models/user_model.dart';
import '../../features/maintenance/data/models/maintenance_entry_model.dart';
import '../../features/map/data/models/service_center_model.dart';
import '../../features/reminders/data/models/reminder_model.dart';
import '../../features/vehicles/data/models/vehicle_model.dart';
import '../constants/app_constants.dart';

Future<void> initHive() async {
  await Hive.initFlutter();
  Hive
    ..registerAdapter(UserModelAdapter())
    ..registerAdapter(VehicleModelAdapter())
    ..registerAdapter(MaintenanceEntryModelAdapter())
    ..registerAdapter(MaintenancePlanModelAdapter())
    ..registerAdapter(ReminderModelAdapter())
    ..registerAdapter(ServiceCenterModelAdapter());

  await Future.wait([
    Hive.openBox<UserModel>(HiveBoxes.users),
    Hive.openBox<VehicleModel>(HiveBoxes.vehicles),
    Hive.openBox<MaintenanceEntryModel>(HiveBoxes.maintenanceEntries),
    Hive.openBox<MaintenancePlanModel>(HiveBoxes.maintenancePlans),
    Hive.openBox<ReminderModel>(HiveBoxes.reminders),
    Hive.openBox<ServiceCenterModel>(HiveBoxes.serviceCenters),
    Hive.openBox<dynamic>(HiveBoxes.settings),
  ]);
}
