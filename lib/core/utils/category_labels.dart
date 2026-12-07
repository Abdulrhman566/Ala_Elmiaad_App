import '../../features/maintenance/domain/entities/maintenance_entry_entity.dart';
import '../../l10n/app_localizations.dart';

extension MaintenanceCategoryLabel on MaintenanceCategory {
  String label(AppLocalizations l10n) => switch (this) {
        MaintenanceCategory.oil => l10n.catOil,
        MaintenanceCategory.oilFilter => l10n.catOilFilter,
        MaintenanceCategory.airFilter => l10n.catAirFilter,
        MaintenanceCategory.tires => l10n.catTires,
        MaintenanceCategory.brakes => l10n.catBrakes,
        MaintenanceCategory.battery => l10n.catBattery,
        MaintenanceCategory.chain => l10n.catChain,
        MaintenanceCategory.other => l10n.catOther,
      };
}
