import 'dart:async';

import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/locale/settings_store.dart';
import '../../../../core/session/session_provider.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../../domain/repositories/vehicle_repository.dart';
import '../../domain/usecases/vehicle_usecases.dart';

class VehiclesState extends Equatable {
  const VehiclesState({
    this.status = DataStatus.loading,
    this.vehicles = const [],
    this.activeId,
  });

  final DataStatus status;
  final List<VehicleEntity> vehicles;
  final String? activeId;

  VehicleEntity? get active {
    for (final v in vehicles) {
      if (v.id == activeId) return v;
    }
    return null;
  }

  VehiclesState copyWith({
    DataStatus? status,
    List<VehicleEntity>? vehicles,
    String? activeId,
    bool clearActive = false,
  }) =>
      VehiclesState(
        status: status ?? this.status,
        vehicles: vehicles ?? this.vehicles,
        activeId: clearActive ? null : (activeId ?? this.activeId),
      );

  @override
  List<Object?> get props => [status, vehicles, activeId];
}

@injectable
class VehiclesCubit extends Cubit<VehiclesState> {
  VehiclesCubit(
    this._repository,
    this._session,
    this._settings,
    this._updateOdometer,
    this._deleteVehicle,
  ) : super(const VehiclesState()) {
    final uid = _session.uid;
    if (uid == null) {
      emit(const VehiclesState(status: DataStatus.failure));
      return;
    }
    _uid = uid;
    emit(VehiclesState(activeId: _settings.activeVehicleId(uid)));
    _subscription = _repository.watch(uid).listen(
          _onData,
          onError: (Object _) => emit(state.copyWith(status: DataStatus.failure)),
        );
  }

  final VehicleRepository _repository;
  final SessionProvider _session;
  final SettingsStore _settings;
  final UpdateOdometerUseCase _updateOdometer;
  final DeleteVehicleUseCase _deleteVehicle;
  late final String _uid;
  StreamSubscription<List<VehicleEntity>>? _subscription;

  void _onData(List<VehicleEntity> data) {
    final vehicles = [...data]..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    var activeId = state.activeId;
    if (activeId == null || !vehicles.any((v) => v.id == activeId)) {
      activeId = vehicles.isEmpty ? null : vehicles.first.id;
      unawaited(_settings.setActiveVehicleId(_uid, activeId));
    }
    emit(
      VehiclesState(
        status: DataStatus.ready,
        vehicles: vehicles,
        activeId: activeId,
      ),
    );
  }

  Future<void> select(String id) async {
    await _settings.setActiveVehicleId(_uid, id);
    emit(state.copyWith(activeId: id));
  }

  /// إضافة أو تعديل. العربية الجديدة بتبقى هي النشطة.
  Future<Result<void>> save(VehicleEntity vehicle, {required bool isNew}) async {
    if (isNew) await select(vehicle.id);
    return _repository.save(vehicle);
  }

  Future<Result<void>> updateOdometer(VehicleEntity vehicle, int km) =>
      _updateOdometer(UpdateOdometerParams(vehicle, km));

  Future<Result<void>> delete(VehicleEntity vehicle) => _deleteVehicle(vehicle);

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
