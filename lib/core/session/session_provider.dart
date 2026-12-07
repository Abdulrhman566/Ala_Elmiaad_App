import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../features/auth/data/datasources/auth_local_data_source.dart';

/// بيدّي رقم المستخدم الحالي (uid) للـ repositories والـ cubits.
/// بيشتغل أوفلاين: لو Firebase Auth مفيهوش مستخدم بنقرأ من كاش Hive.
@lazySingleton
class SessionProvider {
  SessionProvider(this._auth, this._local);

  final FirebaseAuth _auth;
  final AuthLocalDataSource _local;

  String? get uid => _auth.currentUser?.uid ?? _local.getCachedUser()?.uid;
}
