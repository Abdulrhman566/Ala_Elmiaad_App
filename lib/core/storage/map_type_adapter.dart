import 'package:hive/hive.dart';

/// Adapter عام: بيكتب الموديل كـ Map (نفس toMap بتاع Firestore).
/// ده بيضمن إن Hive وFirestore دايماً متوافقين مع نفس الموديل،
/// وبيشيل الحاجة لـ hive_generator (اللي بيتعارض مع injectable_generator).
abstract class MapTypeAdapter<T> extends TypeAdapter<T> {
  Map<String, dynamic> toMap(T value);
  T fromMap(Map<String, dynamic> map);

  @override
  T read(BinaryReader reader) =>
      fromMap(Map<String, dynamic>.from(reader.readMap()));

  @override
  void write(BinaryWriter writer, T obj) => writer.writeMap(toMap(obj));
}
