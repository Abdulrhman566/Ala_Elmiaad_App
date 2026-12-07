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
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../domain/entities/maintenance_entry_entity.dart';
import '../../domain/entities/maintenance_plan_entity.dart';
import '../cubit/plans_cubit.dart';
import '../widgets/category_chips.dart';

class PlanFormArgs {
  const PlanFormArgs({required this.vehicleId, this.plan});

  final String vehicleId;
  final MaintenancePlanEntity? plan;
}

/// خطة صيانة: كل كام كم و/أو كل كام شهر + آخر مرة اتعملت.
class PlanFormPage extends StatefulWidget {
  const PlanFormPage({super.key, required this.args});

  final PlanFormArgs args;

  @override
  State<PlanFormPage> createState() => _PlanFormPageState();
}

class _PlanFormPageState extends State<PlanFormPage> {
  final _formKey = GlobalKey<FormState>();
  late MaintenanceCategory _category =
      widget.args.plan?.category ?? MaintenanceCategory.oil;
  late DateTime _lastDate = widget.args.plan?.lastServiceDate ?? DateTime.now();
  late final _intervalKm =
      TextEditingController(text: widget.args.plan?.intervalKm?.toString());
  late final _intervalMonths =
      TextEditingController(text: widget.args.plan?.intervalMonths?.toString());
  late final TextEditingController _lastKm;
  bool _saving = false;
  bool _needsOne = false;

  @override
  void initState() {
    super.initState();
    final vehicle = context
        .read<VehiclesCubit>()
        .state
        .vehicles
        .where((v) => v.id == widget.args.vehicleId);
    _lastKm = TextEditingController(
      text: (widget.args.plan?.lastServiceKm ??
              (vehicle.isEmpty ? null : vehicle.first.odometerKm))
          ?.toString(),
    );
  }

  @override
  void dispose() {
    _intervalKm.dispose();
    _intervalMonths.dispose();
    _lastKm.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _lastDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _lastDate = picked);
  }

  String? _optionalPositive(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final n = Digits.parseInt(value);
    return (n == null || n <= 0) ? context.l10n.invalidNumber : null;
  }

  Future<void> _submit() async {
    final km = Digits.parseInt(_intervalKm.text);
    final months = Digits.parseInt(_intervalMonths.text);
    setState(() => _needsOne = km == null && months == null);
    if (!(_formKey.currentState?.validate() ?? false) || _needsOne) return;
    final uid = getIt<SessionProvider>().uid;
    if (uid == null) return;
    setState(() => _saving = true);
    final old = widget.args.plan;
    final plan = MaintenancePlanEntity(
      id: old?.id ?? IdGenerator.next(),
      userId: uid,
      vehicleId: widget.args.vehicleId,
      category: _category,
      intervalKm: km,
      intervalMonths: months,
      lastServiceKm: Digits.parseInt(_lastKm.text),
      lastServiceDate: _lastDate,
      createdAt: old?.createdAt ?? DateTime.now(),
    );
    final result = await context.read<PlansCubit>().save(plan);
    if (!mounted) return;
    setState(() => _saving = false);
    if (handleResult(context, result)) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.args.plan == null ? l10n.addPlan : l10n.editPlan),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Text(l10n.maintenanceType, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              CategoryPicker(
                value: _category,
                onChanged: (c) => setState(() => _category = c),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(l10n.repeatEvery, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _intervalKm,
                label: l10n.intervalKmLabel,
                icon: Icons.speed_rounded,
                keyboardType: TextInputType.number,
                validator: _optionalPositive,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _intervalMonths,
                label: l10n.intervalMonthsLabel,
                icon: Icons.date_range_rounded,
                keyboardType: TextInputType.number,
                validator: _optionalPositive,
              ),
              if (_needsOne)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: Text(
                    l10n.planNeedsInterval,
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
              const SizedBox(height: AppSpacing.lg),
              Text(l10n.lastService, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _lastKm,
                label: l10n.odometerAtService,
                icon: Icons.speed_rounded,
                keyboardType: TextInputType.number,
                validator: (v) =>
                    Digits.parseInt(v) == null ? l10n.fieldRequired : null,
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
                  child: Text(context.fmt.date(_lastDate)),
                ),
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
