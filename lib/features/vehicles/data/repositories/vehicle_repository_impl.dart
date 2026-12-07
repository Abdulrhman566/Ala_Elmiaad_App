import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/sync/entity_repository.dart';
import '../../../../core/sync/synced_collection.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../../domain/repositories/vehicle_repository.dart';
import '../models/vehicle_model.dart';

@LazySingleton(as: VehicleRepository)
class VehicleRepositoryImpl
    extends LocalFirstRepository<VehicleModel, VehicleEntity>
    implements VehicleRepository {
  VehicleRepositoryImpl(FirebaseFirestore firestore)
      : super(
          SyncedCollection<VehicleModel>(
            name: FirestoreCollections.vehicles,
            box: Hive.box<VehicleModel>(HiveBoxes.vehicles),
            meta: Hive.box<dynamic>(HiveBoxes.settings),
            remote: firestore.collection(FirestoreCollections.vehicles),
            idOf: (m) => m.id,
            userIdOf: (m) => m.userId,
            isSynced: (m) => m.synced,
            withSynced: (m, synced) => m.copyWith(synced: synced),
            toFirestore: (m) => m.toFirestoreMap(),
            fromMap: VehicleModel.fromMap,
          ),
        );

  @override
  VehicleModel toModel(VehicleEntity entity) => VehicleModel.fromEntity(entity);
}
