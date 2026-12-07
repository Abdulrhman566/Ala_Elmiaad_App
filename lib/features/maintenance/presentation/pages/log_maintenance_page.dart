import 'package:ala_elmiaad_app/features/vehicles/presentation/cubit/vehicle_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/session/session_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/digits.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../../vehicles/presentation/widgets/vehicle_icon.dart';
import '../../domain/entities/maintenance_entry_entity.dart';
import '../cubit/maintenance_cubit.dart';
import '../widgets/category_chips.dart';

class LogMaintenanceArgs {
  const LogMaintenanceArgs({this.vehicleId, this.category, this.entry});

  final String? vehicleId;
  final MaintenanceCategory? category;

  /// لو موجود، الشاشة بتعدّل السجل ده.
  final MaintenanceEntryEntity? entry;
}

/// تسجيل صيانة جديدة (تكلفة + تاريخ + عداد) أو تعديل واحدة موجودة.
class LogMaintenancePage extends StatefulWidget {
  const LogMaintenancePage({super.key, this.args = const LogMaintenanceArgs()});

  final LogMaintenanceArgs args;

  @override
  State<LogMaintenancePage> createState() => _LogMaintenancePageState();
}

class _LogMaintenancePageState extends State<LogMaintenancePage> {
  final _formKey = GlobalKey<FormState>();
  late String? _vehicleId;
  late MaintenanceCategory _category;
  late DateTime _date;
  late final TextEditingController _odometer;
  late final TextEditingController _cost;
  late final TextEditingController _notes;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final entry = widget.args.entry;
    final vehicles = context.read<VehiclesCubit>().state;
    _vehicleId = entry?.vehicleId ?? widget.args.vehicleId ?? vehicles.activeId;
    _category = entry?.category ?? widget.args.category ?? MaintenanceCategory.oil;
    _date = entry?.date ?? DateTime.now();
    final vehicle = vehicles.vehicles.where((v) => v.id == _vehicleId);
    _odometer = TextEditingController(
      text: (entry?.odometerKm ?? (vehicle.isEmpty ? null : vehicle.first.odometerKm))
          ?.toString(),
    );
    _cost = TextEditingController(text: entry?.cost.toString());
    _notes = TextEditingController(text: entry?.notes);
  }

  @override
  void dispose() {
    _odometer.dispose();
    _cost.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final uid = getIt<SessionProvider>().uid;
    final vehicleId = _vehicleId;
    if (uid == null || vehicleId == null) return;
    setState(() => _saving = true);
    final old = widget.args.entry;
    final notes = _notes.text.trim();
    final entry = MaintenanceEntryEntity(
      id: old?.id ?? IdGenerator.next(),
      userId: uid,
      vehicleId: vehicleId,
      category: _category,
      odometerKm: Digits.parseInt(_odometer.text)!,
      cost: Digits.parseDouble(_cost.text)!,
      date: _date,
      notes: notes.isEmpty ? null : notes,
      createdAt: old?.createdAt ?? DateTime.now(),
    );
    final result = await context.read<MaintenanceCubit>().save(entry);
    if (!mounted) return;
    setState(() => _saving = false);
    if (handleResult(context, result)) {
      context.showMessage(context.l10n.maintenanceSaved);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vehicles = context.watch<VehiclesCubit>().state.vehicles;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.args.entry == null ? l10n.logMaintenance : l10n.editMaintenance,
        ),
      ),
      body: SafeArea(
        child: vehicles.isEmpty
            ? Center(child: Text(l10n.noVehiclesTitle))
            : Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: [
                    if (vehicles.length > 1) ...[
                      DropdownButtonFormField<String>(
                        initialValue: _vehicleId,
                        decoration: InputDecoration(
                          labelText: l10n.vehicle,
                          filled: true,
                          border: const OutlineInputBorder(),
                        ),
                        items: [
                          for (final v in vehicles)
                            DropdownMenuItem(value: v.id, child: Text(v.displayName)),
                        ],
                        onChanged: (id) => setState(() {
                          _vehicleId = id;
                          final v = vehicles.firstWhere((e) => e.id == id);
                          _odometer.text = v.odometerKm.toString();
                        }),
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    Text(l10n.maintenanceType,
                        style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: AppSpacing.sm),
                    CategoryPicker(
                      value: _category,
                      onChanged: (c) => setState(() => _category = c),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    InkWell(
                      onTap: _pickDate,
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: l10n.date,
                          filled: true,
                          prefixIcon: const Icon(Icons.event_rounded),
                          border: const OutlineInputBorder(),
                        ),
                        child: Text(context.fmt.date(_date)),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: _odometer,
                      label: l10n.odometerAtService,
                      icon: Icons.speed_rounded,
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        final km = Digits.parseInt(v);
                        if (km == null) return l10n.fieldRequired;
                        return km < 0 ? l10n.invalidNumber : null;
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: _cost,
                      label: l10n.cost,
                      icon: Icons.payments_rounded,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      validator: (v) {
                        final cost = Digits.parseDouble(v);
                        if (cost == null) return l10n.fieldRequired;
                        return cost < 0 ? l10n.invalidNumber : null;
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: _notes,
                      label: l10n.notesOptional,
                      icon: Icons.notes_rounded,
                      textInputAction: TextInputAction.done,
                      onSubmitted: _submit,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    PrimaryButton(
                      label: l10n.save,
                      onPressed: _submit,
                      isLoading: _saving,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
