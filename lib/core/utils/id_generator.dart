import 'dart:math';

abstract final class IdGenerator {
  static final Random _random = Random();

  /// معرّف فريد بدون إنترنت: الوقت بالميكروثانية + رقم عشوائي.
  static String next() {
    final time = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    final noise = _random.nextInt(1 << 32).toRadixString(36);
    return '$time$noise';
  }

  /// رقم ثابت (نفس النص = نفس الرقم) لإشعارات flutter_local_notifications.
  /// أقل من 2^30 علشان نقدر نضاعفه (إشعارين لكل تذكير) من غير ما نعدّي int32.
  static int stableInt(String text) {
    var hash = 0x811c9dc5;
    for (final unit in text.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash & 0x3fffffff;
  }
}
