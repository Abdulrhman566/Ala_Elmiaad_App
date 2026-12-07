import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  const UserEntity({
    required this.uid,
    required this.email,
    required this.name,
    required this.languageCode,
    required this.createdAt,
  });

  final String uid;
  final String email;
  final String name;

  /// 'ar' أو 'en'. بتتزامن مع بروفايل المستخدم في Firestore.
  final String languageCode;
  final DateTime createdAt;

  UserEntity copyWith({String? languageCode}) => UserEntity(
        uid: uid,
        email: email,
        name: name,
        languageCode: languageCode ?? this.languageCode,
        createdAt: createdAt,
      );

  @override
  List<Object?> get props => [uid, email, name, languageCode, createdAt];
}
