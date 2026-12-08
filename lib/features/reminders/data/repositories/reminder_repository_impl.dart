import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/sync/entity_repository.dart';
import '../../../../core/sync/synced_collection.dart';
import '../../domain/entities/reminder_entity.dart';
import '../../domain/repositories/reminder_repository.dart';
import '../models/reminder_model.dart';

@LazySingleton(as: ReminderRepository)
class ReminderRepositoryImpl
    extends LocalFirstRepository<ReminderModel, ReminderEntity>
    implements ReminderRepository {
  ReminderRepositoryImpl(FirebaseFirestore firestore)
      : super(
          SyncedCollection<ReminderModel>(
            name: FirestoreCollections.reminders,
            box: Hive.box<ReminderModel>(HiveBoxes.reminders),
            meta: Hive.box<dynamic>(HiveBoxes.settings),
            remote: firestore.collection(FirestoreCollections.reminders),
            idOf: (m) => m.id,
            userIdOf: (m) => m.userId,
            isSynced: (m) => m.synced,
            withSynced: (m, synced) => m.copyWith(synced: synced),
            toFirestore: (m) => m.toFirestoreMap(),
            fromMap: ReminderModel.fromMap,
          ),
        );

  @override
  ReminderModel toModel(ReminderEntity entity) =>
      ReminderModel.fromEntity(entity);
}
