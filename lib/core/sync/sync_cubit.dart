import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../session/session_provider.dart';
import 'sync_service.dart';

class SyncState extends Equatable {
  const SyncState({this.pending = 0, this.isSyncing = false, this.offline = false});

  final int pending;
  final bool isSyncing;

  /// آخر محاولة مزامنة فشلت (مفيش نت).
  final bool offline;

  SyncState copyWith({int? pending, bool? isSyncing, bool? offline}) => SyncState(
        pending: pending ?? this.pending,
        isSyncing: isSyncing ?? this.isSyncing,
        offline: offline ?? this.offline,
      );

  @override
  List<Object?> get props => [pending, isSyncing, offline];
}

@injectable
class SyncCubit extends Cubit<SyncState> {
  SyncCubit(this._service, this._session) : super(const SyncState()) {
    _changes = _service.changes.listen((_) => _refreshPending());
    _timer = Timer.periodic(const Duration(minutes: 2), (_) {
      if (state.offline || state.pending > 0) syncNow();
    });
    _refreshPending();
    syncNow();
  }

  final SyncService _service;
  final SessionProvider _session;
  StreamSubscription<void>? _changes;
  Timer? _timer;

  void _refreshPending() {
    final uid = _session.uid;
    if (uid == null || isClosed) return;
    emit(state.copyWith(pending: _service.pending(uid)));
  }

  Future<void> syncNow() async {
    final uid = _session.uid;
    if (uid == null || state.isSyncing || isClosed) return;
    emit(state.copyWith(isSyncing: true));
    final online = await _service.syncAll(uid);
    if (isClosed) return;
    emit(
      state.copyWith(
        isSyncing: false,
        offline: !online,
        pending: _service.pending(uid),
      ),
    );
  }

  @override
  Future<void> close() async {
    _timer?.cancel();
    await _changes?.cancel();
    return super.close();
  }
}
