import 'package:ala_elmiaad_app/features/maintenance/data/models/maintenance_paln_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/sync/entity_repository.dart';
import '../../../../core/sync/synced_collection.dart';
import '../../domain/entities/maintenance_plan_entity.dart';
import '../../domain/repositories/maintenance_plan_repository.dart';

@LazySingleton(as: MaintenancePlanRepository)
class MaintenancePlanRepositoryImpl
    extends LocalFirstRepository<MaintenancePlanModel, MaintenancePlanEntity>
    implements MaintenancePlanRepository {
  MaintenancePlanRepositoryImpl(FirebaseFirestore firestore)
      : super(
          SyncedCollection<MaintenancePlanModel>(
            name: FirestoreCollections.maintenancePlans,
            box: Hive.box<MaintenancePlanModel>(HiveBoxes.maintenancePlans),
            meta: Hive.box<dynamic>(HiveBoxes.settings),
            remote:
                firestore.collection(FirestoreCollections.maintenancePlans),
            idOf: (m) => m.id,
            userIdOf: (m) => m.userId,
            isSynced: (m) => m.synced,
            withSynced: (m, synced) => m.copyWith(synced: synced),
            toFirestore: (m) => m.toFirestoreMap(),
            fromMap: MaintenancePlanModel.fromMap,
          ),
        );

  @override
  MaintenancePlanModel toModel(MaintenancePlanEntity entity) =>
      MaintenancePlanModel.fromEntity(entity);
}
