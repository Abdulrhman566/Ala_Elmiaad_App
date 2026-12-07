import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/digits.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../domain/entities/vehicle_entity.dart';

/// تحديث العداد يدوياً. بعد الحفظ التذكيرات بتتحسب تاني تلقائياً.
Future<void> showOdometerDialog(BuildContext context, VehicleEntity vehicle) async {
  final cubit = context.read<VehiclesCubit>();
  final l10n = context.l10n;
  final fmt = context.fmt;
  final controller = TextEditingController(text: vehicle.odometerKm.toString());
  final formKey = GlobalKey<FormState>();

  final km = await showDialog<int>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.updateOdometer),
      content: Form(
        key: formKey,
        child: TextFormField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: l10n.currentOdometer,
            helperText: l10n.odometerHelper(fmt.km(vehicle.odometerKm)),
            suffixText: l10n.kmUnit,
          ),
          validator: (value) {
            final parsed = Digits.parseInt(value);
            if (parsed == null) return l10n.fieldRequired;
            if (parsed < vehicle.odometerKm) return l10n.errInvalidOdometer;
            return null;
          },
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l10n.cancel)),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(96, 44)),
          onPressed: () {
            if (formKey.currentState?.validate() ?? false) {
              Navigator.of(ctx).pop(Digits.parseInt(controller.text));
            }
          },
          child: Text(l10n.save),
        ),
      ],
    ),
  );
  controller.dispose();
  if (km == null || !context.mounted) return;
  final result = await cubit.updateOdometer(vehicle, km);
  if (!context.mounted) return;
  if (handleResult(context, result)) context.showMessage(l10n.odometerUpdated);
}
