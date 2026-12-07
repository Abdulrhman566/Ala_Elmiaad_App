import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../constants/app_constants.dart';

/// تخزين إعدادات بسيطة على الجهاز (اللغة).
@lazySingleton
class SettingsStore {
  Box<dynamic> get _box => Hive.box<dynamic>(HiveBoxes.settings);

  String? get languageCode =>
      _box.get(AppConstants.settingsLanguageKey) as String?;

  Future<void> setLanguageCode(String code) =>
      _box.put(AppConstants.settingsLanguageKey, code);

  String? getString(String key) => _box.get(key) as String?;

  Future<void> setString(String key, String? value) =>
      value == null ? _box.delete(key) : _box.put(key, value);

  int? getInt(String key) => _box.get(key) as int?;

  Future<void> setInt(String key, int value) => _box.put(key, value);

  String? activeVehicleId(String uid) => getString('active_vehicle_$uid');

  Future<void> setActiveVehicleId(String uid, String? id) =>
      setString('active_vehicle_$uid', id);

  DateTime? snoozeUntil(String reminderId) {
    final text = getString('snooze_$reminderId');
    return text == null ? null : DateTime.tryParse(text);
  }

  Future<void> setSnoozeUntil(String reminderId, DateTime? value) =>
      setString('snooze_$reminderId', value?.toIso8601String());

  /// آخر حالة اتبعت عنها إشعار فوري (0 سليم، 1 قريب، 2 متأخر).
  int lastNotifiedStatus(String reminderId) => getInt('notified_$reminderId') ?? 0;

  Future<void> setLastNotifiedStatus(String reminderId, int status) =>
      setInt('notified_$reminderId', status);
}
