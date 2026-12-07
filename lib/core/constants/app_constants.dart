/// أسماء مجموعات Firestore.
abstract final class FirestoreCollections {
  static const String users = 'users';
  static const String vehicles = 'vehicles';
  static const String maintenanceEntries = 'maintenance_entries';
  static const String maintenancePlans = 'maintenance_plans';
  static const String reminders = 'reminders';
  static const String serviceCenters = 'service_centers';
}

/// أسماء صناديق Hive.
abstract final class HiveBoxes {
  static const String users = 'users_box';
  static const String vehicles = 'vehicles_box';
  static const String maintenanceEntries = 'maintenance_entries_box';
  static const String maintenancePlans = 'maintenance_plans_box';
  static const String reminders = 'reminders_box';
  static const String serviceCenters = 'service_centers_box';
  static const String settings = 'settings_box';
}

/// معرّفات أنواع Hive. لازم تفضل ثابتة ومش متكررة.
abstract final class HiveTypeIds {
  static const int user = 0;
  static const int vehicle = 1;
  static const int maintenanceEntry = 2;
  static const int maintenancePlan = 3;
  static const int reminder = 4;
  static const int serviceCenter = 5;
}

abstract final class AppConstants {
  static const String defaultLanguageCode = 'ar';
  static const String settingsLanguageKey = 'language_code';
  static const String cachedUserKey = 'current_user';
  static const int minPasswordLength = 6;

  /// Firestore بيحتفظ بالكتابة في الطابور لو مفيش نت، فالـ Future ممكن ما يخلصش.
  /// بنستنى الوقت ده بس، وبعدها نكمل بنمط Hive الأول.
  static const Duration firestoreTimeout = Duration(seconds: 8);
}
