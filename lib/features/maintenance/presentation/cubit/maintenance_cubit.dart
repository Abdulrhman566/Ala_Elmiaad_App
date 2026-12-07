import 'dart:async';

import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/session/session_provider.dart';
import '../../domain/entities/maintenance_entry_entity.dart';
import '../../domain/repositories/maintenance_entry_repository.dart';
import '../../domain/services/maintenance_stats.dart';
import '../../domain/usecases/maintenance_usecases.dart';

class MaintenanceFilter extends Equatable {
  const MaintenanceFilter({
    this.allVehicles = false,
    this.category,
    this.period = HistoryPeriod.all,
  });

  final bool allVehicles;
  final MaintenanceCategory? category;
  final HistoryPeriod period;

  MaintenanceFilter copyWith({
    bool? allVehicles,
    MaintenanceCategory? category,
    bool clearCategory = false,
    HistoryPeriod? period,
  }) =>
      MaintenanceFilter(
        allVehicles: allVehicles ?? this.allVehicles,
        category: clearCategory ? null : (category ?? this.category),
        period: period ?? this.period,
      );

  @override
  List<Object?> get props => [allVehicles, category, period];
}

class MaintenanceState extends Equatable {
  const MaintenanceState({
    this.status = DataStatus.loading,
    this.entries = const [],
    this.filter = const MaintenanceFilter(),
  });

  final DataStatus status;
  final List<MaintenanceEntryEntity> entries;
  final MaintenanceFilter filter;

  MaintenanceState copyWith({
    DataStatus? status,
    List<MaintenanceEntryEntity>? entries,
    MaintenanceFilter? filter,
  }) =>
      MaintenanceState(
        status: status ?? this.status,
        entries: entries ?? this.entries,
        filter: filter ?? this.filter,
      );

  @override
  List<Object?> get props => [status, entries, filter];
}

@injectable
class MaintenanceCubit extends Cubit<MaintenanceState> {
  MaintenanceCubit(
    this._repository,
    this._session,
    this._save,
    this._delete,
  ) : super(const MaintenanceState()) {
    final uid = _session.uid;
    if (uid == null) {
      emit(state.copyWith(status: DataStatus.failure));
      return;
    }
    _subscription = _repository.watch(uid).listen(
          (data) => emit(state.copyWith(status: DataStatus.ready, entries: data)),
          onError: (Object _) => emit(state.copyWith(status: DataStatus.failure)),
        );
  }

  final MaintenanceEntryRepository _repository;
  final SessionProvider _session;
  final SaveMaintenanceEntryUseCase _save;
  final DeleteMaintenanceEntryUseCase _delete;
  StreamSubscription<List<MaintenanceEntryEntity>>? _subscription;

  void setCategory(MaintenanceCategory? category) => emit(
        state.copyWith(
          filter: category == null
              ? state.filter.copyWith(clearCategory: true)
              : state.filter.copyWith(category: category),
        ),
      );

  void setPeriod(HistoryPeriod period) =>
      emit(state.copyWith(filter: state.filter.copyWith(period: period)));

  void setAllVehicles(bool value) =>
      emit(state.copyWith(filter: state.filter.copyWith(allVehicles: value)));

  Future<Result<void>> save(MaintenanceEntryEntity entry) => _save(entry);

  Future<Result<void>> delete(MaintenanceEntryEntity entry) => _delete(entry);

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
