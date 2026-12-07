import 'package:cloud_firestore/cloud_firestore.dart';

/// بيقبل Timestamp (Firestore) أو DateTime (Hive) أو String أو int.
DateTime parseDate(Object? value) {
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  if (value is String) return DateTime.parse(value);
  if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
  return DateTime.now();
}

DateTime? parseDateOrNull(Object? value) =>
    value == null ? null : parseDate(value);

double parseDouble(Object? value) => (value as num?)?.toDouble() ?? 0;

int parseInt(Object? value) => (value as num?)?.toInt() ?? 0;

T enumFromName<T extends Enum>(List<T> values, Object? name, T fallback) =>
    values.asNameMap()[name] ?? fallback;
