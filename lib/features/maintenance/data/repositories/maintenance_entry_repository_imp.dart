import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/sync/entity_repository.dart';
import '../../../../core/sync/synced_collection.dart';
import '../../domain/entities/maintenance_entry_entity.dart';
import '../../domain/repositories/maintenance_entry_repository.dart';
import '../models/maintenance_entry_model.dart';

@LazySingleton(as: MaintenanceEntryRepository)
class MaintenanceEntryRepositoryImpl
    extends LocalFirstRepository<MaintenanceEntryModel, MaintenanceEntryEntity>
    implements MaintenanceEntryRepository {
  MaintenanceEntryRepositoryImpl(FirebaseFirestore firestore)
      : super(
          SyncedCollection<MaintenanceEntryModel>(
            name: FirestoreCollections.maintenanceEntries,
            box: Hive.box<MaintenanceEntryModel>(HiveBoxes.maintenanceEntries),
            meta: Hive.box<dynamic>(HiveBoxes.settings),
            remote:
                firestore.collection(FirestoreCollections.maintenanceEntries),
            idOf: (m) => m.id,
            userIdOf: (m) => m.userId,
            isSynced: (m) => m.synced,
            withSynced: (m, synced) => m.copyWith(synced: synced),
            toFirestore: (m) => m.toFirestoreMap(),
            fromMap: MaintenanceEntryModel.fromMap,
          ),
        );

  @override
  MaintenanceEntryModel toModel(MaintenanceEntryEntity entity) =>
      MaintenanceEntryModel.fromEntity(entity);
}
