import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/map_type_adapter.dart';
import '../../../../core/utils/firestore_parsing.dart';
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    required super.email,
    required super.name,
    required super.languageCode,
    required super.createdAt,
    this.synced = false,
  });

  /// false = اتحفظ في Hive بس ولسه ما اتأكدش في Firestore.
  final bool synced;

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        uid: map['uid'] as String,
        email: map['email'] as String? ?? '',
        name: map['name'] as String? ?? '',
        languageCode:
            map['language'] as String? ?? AppConstants.defaultLanguageCode,
        createdAt: parseDate(map['createdAt']),
        synced: map['synced'] as bool? ?? false,
      );

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'email': email,
        'name': name,
        'language': languageCode,
        'createdAt': createdAt,
        'synced': synced,
      };

  /// نسخة Firestore: من غير الـ flag المحلي.
  Map<String, dynamic> toFirestoreMap() => toMap()..remove('synced');

  @override
  UserModel copyWith({String? languageCode, bool? synced}) => UserModel(
        uid: uid,
        email: email,
        name: name,
        languageCode: languageCode ?? this.languageCode,
        createdAt: createdAt,
        synced: synced ?? this.synced,
      );

  @override
  List<Object?> get props => [...super.props, synced];
}

class UserModelAdapter extends MapTypeAdapter<UserModel> {
  @override
  int get typeId => HiveTypeIds.user;

  @override
  Map<String, dynamic> toMap(UserModel value) => value.toMap();

  @override
  UserModel fromMap(Map<String, dynamic> map) => UserModel.fromMap(map);
}
