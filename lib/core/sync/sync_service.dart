import 'dart:async';

import 'package:injectable/injectable.dart';

import '../../features/maintenance/domain/repositories/maintenance_entry_repository.dart';
import '../../features/maintenance/domain/repositories/maintenance_plan_repository.dart';
import '../../features/reminders/domain/repositories/reminder_repository.dart';
import '../../features/vehicles/domain/repositories/vehicle_repository.dart';
import 'syncable.dart';

/// بينسّق مزامنة كل الكيانات مع Firestore.
@lazySingleton
class SyncService {
  SyncService(
    VehicleRepository vehicles,
    MaintenanceEntryRepository entries,
    MaintenancePlanRepository plans,
    ReminderRepository reminders,
  ) : _all = [vehicles, plans, entries, reminders];

  final List<Syncable> _all;

  /// true لو كل المزامنات نجحت (يعني في اتصال).
  Future<bool> syncAll(String uid) async {
    var online = true;
    for (final repo in _all) {
      if (!await repo.sync(uid)) {
        online = false;
        break; // لو الأولى فشلت فأكيد مفيش نت، منضيّعش وقت.
      }
    }
    return online;
  }

  int pending(String uid) =>
      _all.fold<int>(0, (sum, repo) => sum + repo.pendingCount(uid));

  Stream<void> get changes {
    final controller = StreamController<void>();
    final subscriptions = <StreamSubscription<void>>[];
    controller
      ..onListen = () {
        for (final repo in _all) {
          subscriptions.add(repo.changes.listen((_) => controller.add(null)));
        }
      }
      ..onCancel = () async {
        for (final s in subscriptions) {
          await s.cancel();
        }
      };
    return controller.stream;
  }
}
