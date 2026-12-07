import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF0D4F3C);
  static const Color primaryLight = Color(0xFF5FD1A8); // للثيم الداكن
  static const Color onPrimaryDark = Color(0xFF00382A);
  static const Color amber = Color(0xFFF2A900); // اللون المميز

  // حالات الصيانة
  static const Color statusOk = Color(0xFF2E9E5B); // سليم
  static const Color statusSoon = Color(0xFFF2A900); // قريب
  static const Color statusLate = Color(0xFFD64545); // متأخر

  static const Color lightBackground = Color(0xFFF6F8F7);
  static const Color darkBackground = Color(0xFF0F1512);
}
