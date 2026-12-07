import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../models/user_model.dart';

abstract interface class AuthLocalDataSource {
  UserModel? getCachedUser();
  Future<void> cacheUser(UserModel user);
  Future<void> clear();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  Box<UserModel> get _box => Hive.box<UserModel>(HiveBoxes.users);

  @override
  UserModel? getCachedUser() => _box.get(AppConstants.cachedUserKey);

  @override
  Future<void> cacheUser(UserModel user) =>
      _box.put(AppConstants.cachedUserKey, user);

  @override
  Future<void> clear() => _box.delete(AppConstants.cachedUserKey);
}
