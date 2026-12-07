import 'dart:async';

import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/session/session_provider.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../reminders/domain/services/reminder_planner.dart';
import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../../domain/entities/maintenance_plan_entity.dart';
import '../../domain/repositories/maintenance_plan_repository.dart';
import '../../domain/services/plan_templates.dart';

class PlansState extends Equatable {
  const PlansState({this.status = DataStatus.loading, this.plans = const []});

  final DataStatus status;
  final List<MaintenancePlanEntity> plans;

  @override
  List<Object?> get props => [status, plans];
}

@injectable
class PlansCubit extends Cubit<PlansState> {
  PlansCubit(this._repository, this._planner, this._session)
      : super(const PlansState()) {
    final uid = _session.uid;
    if (uid == null) {
      emit(const PlansState(status: DataStatus.failure));
      return;
    }
    _subscription = _repository.watch(uid).listen(
          (data) => emit(PlansState(status: DataStatus.ready, plans: data)),
          onError: (Object _) => emit(const PlansState(status: DataStatus.failure)),
        );
  }

  final MaintenancePlanRepository _repository;
  final ReminderPlanner _planner;
  final SessionProvider _session;
  StreamSubscription<List<MaintenancePlanEntity>>? _subscription;

  List<MaintenancePlanEntity> forVehicle(String vehicleId) =>
      state.plans.where((p) => p.vehicleId == vehicleId).toList();

  Future<Result<void>> save(MaintenancePlanEntity plan) async {
    final result = await _repository.save(plan);
    if (result is Err<void>) return result;
    await _planner.rebuildForPlan(plan);
    return result;
  }

  Future<Result<void>> delete(MaintenancePlanEntity plan) async {
    final result = await _repository.delete(plan.id);
    if (result is Err<void>) return result;
    await _planner.removeForPlan(plan.id);
    return result;
  }

  /// بيضيف خطط القالب الجاهز لنوع العربية (من غير ما يكرر نوع موجود).
  Future<void> applyTemplates(VehicleEntity vehicle) async {
    final existing = forVehicle(vehicle.id).map((p) => p.category).toSet();
    final now = DateTime.now();
    for (final template in PlanTemplates.forType(vehicle.type)) {
      if (existing.contains(template.category)) continue;
      await save(
        MaintenancePlanEntity(
          id: IdGenerator.next(),
          userId: vehicle.userId,
          vehicleId: vehicle.id,
          category: template.category,
          intervalKm: template.intervalKm,
          intervalMonths: template.intervalMonths,
          lastServiceKm: vehicle.odometerKm,
          lastServiceDate: now,
          createdAt: now,
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
