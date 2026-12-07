/// بيقرأ الأرقام اللي المستخدم يكتبها بالعربي (٠١٢) أو بالإنجليزي (012).
abstract final class Digits {
  static String toAscii(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      if (rune >= 0x0660 && rune <= 0x0669) {
        buffer.writeCharCode(rune - 0x0660 + 0x30);
      } else if (rune >= 0x06F0 && rune <= 0x06F9) {
        buffer.writeCharCode(rune - 0x06F0 + 0x30);
      } else if (rune == 0x066B) {
        buffer.write('.'); // الفاصلة العشرية العربية
      } else if (rune == 0x066C || rune == 0x060C) {
        buffer.write(','); // فاصل الآلاف
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString();
  }

  static String _clean(String? text) =>
      toAscii(text ?? '').replaceAll(RegExp(r'[,\s]'), '');

  static int? parseInt(String? text) => int.tryParse(_clean(text));

  static double? parseDouble(String? text) => double.tryParse(_clean(text));
}
