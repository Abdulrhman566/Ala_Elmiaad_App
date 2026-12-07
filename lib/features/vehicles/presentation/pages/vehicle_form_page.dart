import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/session/session_provider.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/digits.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../../domain/vehicle_catalog.dart';
import '../widgets/vehicle_icon.dart';

/// إضافة عربية جديدة، أو تعديل [vehicle] لو اتبعتت.
class VehicleFormPage extends StatefulWidget {
  const VehicleFormPage({super.key, this.vehicle});

  final VehicleEntity? vehicle;

  @override
  State<VehicleFormPage> createState() => _VehicleFormPageState();
}

class _VehicleFormPageState extends State<VehicleFormPage> {
  final _formKey = GlobalKey<FormState>();
  late VehicleType _type = widget.vehicle?.type ?? VehicleType.car;
  late final _brand = TextEditingController(text: widget.vehicle?.brand);
  late final _model = TextEditingController(text: widget.vehicle?.model);
  late final _year = TextEditingController(text: widget.vehicle?.year.toString());
  late final _odometer =
      TextEditingController(text: widget.vehicle?.odometerKm.toString());
  late final _plate = TextEditingController(text: widget.vehicle?.plate);
  bool _saving = false;

  @override
  void dispose() {
    _brand.dispose();
    _model.dispose();
    _year.dispose();
    _odometer.dispose();
    _plate.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final uid = getIt<SessionProvider>().uid;
    if (uid == null) return;
    setState(() => _saving = true);
    final now = DateTime.now();
    final old = widget.vehicle;
    final plate = _plate.text.trim();
    final vehicle = VehicleEntity(
      id: old?.id ?? IdGenerator.next(),
      userId: uid,
      type: _type,
      brand: _brand.text.trim(),
      model: _model.text.trim(),
      year: Digits.parseInt(_year.text)!,
      odometerKm: Digits.parseInt(_odometer.text)!,
      plate: plate.isEmpty ? null : plate,
      createdAt: old?.createdAt ?? now,
      updatedAt: now,
    );
    final result =
        await context.read<VehiclesCubit>().save(vehicle, isNew: old == null);
    if (!mounted) return;
    setState(() => _saving = false);
    if (handleResult(context, result)) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final required = Validators.required(l10n);
    final brands = VehicleCatalog.forType(_type);
    final models = brands[_brand.text.trim()] ?? const <String>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.vehicle == null ? l10n.addVehicle : l10n.editVehicle),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              SegmentedButton<VehicleType>(
                segments: [
                  for (final t in VehicleType.values)
                    ButtonSegment(
                      value: t,
                      icon: Icon(t.icon),
                      label: Text(
                        t == VehicleType.car ? l10n.vehicleCar : l10n.vehicleMotorcycle,
                      ),
                    ),
                ],
                selected: {_type},
                onSelectionChanged: (s) => setState(() => _type = s.first),
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _brand,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.brand,
                  filled: true,
                  border: const OutlineInputBorder(),
                ),
                validator: required,
                onChanged: (_) => setState(() {}),
              ),
              _Suggestions(
                items: brands.keys.toList(),
                onPick: (v) => setState(() => _brand.text = v),
              ),
              TextFormField(
                controller: _model,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.model,
                  filled: true,
                  border: const OutlineInputBorder(),
                ),
                validator: required,
              ),
              _Suggestions(items: models, onPick: (v) => setState(() => _model.text = v)),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _year,
                label: l10n.year,
                icon: Icons.calendar_today_rounded,
                keyboardType: TextInputType.number,
                validator: (value) {
                  final y = Digits.parseInt(value);
                  if (y == null) return l10n.fieldRequired;
                  if (y < 1950 || y > DateTime.now().year + 1) return l10n.invalidYear;
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _odometer,
                label: l10n.currentOdometer,
                icon: Icons.speed_rounded,
                keyboardType: TextInputType.number,
                validator: (value) {
                  final km = Digits.parseInt(value);
                  if (km == null) return l10n.fieldRequired;
                  if (km < 0) return l10n.invalidNumber;
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _plate,
                label: l10n.plateOptional,
                icon: Icons.pin_rounded,
                textInputAction: TextInputAction.done,
                onSubmitted: _submit,
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(label: l10n.save, onPressed: _submit, isLoading: _saving),
            ],
          ),
        ),
      ),
    );
  }
}

class _Suggestions extends StatelessWidget {
  const _Suggestions({required this.items, required this.onPick});

  final List<String> items;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox(height: AppSpacing.sm);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.xs,
        children: [
          for (final item in items)
            ActionChip(label: Text(item), onPressed: () => onPick(item)),
        ],
      ),
    );
  }
}
