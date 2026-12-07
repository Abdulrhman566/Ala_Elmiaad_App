import 'package:material_ui/material_ui.dart';

import '../../domain/entities/maintenance_entry_entity.dart';

extension MaintenanceCategoryIcon on MaintenanceCategory {
  IconData get icon => switch (this) {
        MaintenanceCategory.oil => Icons.oil_barrel_rounded,
        MaintenanceCategory.oilFilter => Icons.filter_alt_rounded,
        MaintenanceCategory.airFilter => Icons.air_rounded,
        MaintenanceCategory.tires => Icons.tire_repair_rounded,
        MaintenanceCategory.brakes => Icons.car_repair_rounded,
        MaintenanceCategory.battery => Icons.battery_charging_full_rounded,
        MaintenanceCategory.chain => Icons.link_rounded,
        MaintenanceCategory.other => Icons.build_rounded,
      };
}
