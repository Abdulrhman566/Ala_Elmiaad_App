import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/l10n_extension.dart';
import '../../domain/entities/vehicle_entity.dart';

extension VehicleTypeUi on VehicleType {
  IconData get icon => this == VehicleType.car
      ? Icons.directions_car_rounded
      : Icons.two_wheeler_rounded;
}

extension VehicleDisplay on VehicleEntity {
  String get displayName => '$brand $model'.trim();

  String typeLabel(BuildContext context) => type == VehicleType.car
      ? context.l10n.vehicleCar
      : context.l10n.vehicleMotorcycle;
}
