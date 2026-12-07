import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../entities/maintenance_entry_entity.dart';

class PlanTemplate {
  const PlanTemplate(this.category, {this.intervalKm, this.intervalMonths});

  final MaintenanceCategory category;
  final int? intervalKm;
  final int? intervalMonths;
}

/// قوالب خطط جاهزة (قيم استرشادية، المستخدم يعدّلها حسب دليل عربيته).
abstract final class PlanTemplates {
  static const List<PlanTemplate> car = [
    PlanTemplate(MaintenanceCategory.oil, intervalKm: 7000, intervalMonths: 6),
    PlanTemplate(MaintenanceCategory.oilFilter, intervalKm: 7000, intervalMonths: 6),
    PlanTemplate(MaintenanceCategory.airFilter, intervalKm: 15000, intervalMonths: 12),
    PlanTemplate(MaintenanceCategory.brakes, intervalKm: 30000, intervalMonths: 24),
    PlanTemplate(MaintenanceCategory.tires, intervalKm: 40000, intervalMonths: 48),
    PlanTemplate(MaintenanceCategory.battery, intervalMonths: 36),
  ];

  static const List<PlanTemplate> motorcycle = [
    PlanTemplate(MaintenanceCategory.oil, intervalKm: 3000, intervalMonths: 3),
    PlanTemplate(MaintenanceCategory.oilFilter, intervalKm: 6000, intervalMonths: 6),
    PlanTemplate(MaintenanceCategory.airFilter, intervalKm: 9000, intervalMonths: 12),
    PlanTemplate(MaintenanceCategory.chain, intervalKm: 3000, intervalMonths: 6),
    PlanTemplate(MaintenanceCategory.brakes, intervalKm: 12000, intervalMonths: 12),
    PlanTemplate(MaintenanceCategory.tires, intervalKm: 15000, intervalMonths: 24),
    PlanTemplate(MaintenanceCategory.battery, intervalMonths: 24),
  ];

  static List<PlanTemplate> forType(VehicleType type) =>
      type == VehicleType.car ? car : motorcycle;
}
