import 'package:flutter/widgets.dart';

abstract final class AppLocales {
  static const Locale arabic = Locale('ar');
  static const Locale english = Locale('en');
  static const List<Locale> supported = [arabic, english];

  static bool isSupported(String code) =>
      supported.any((l) => l.languageCode == code);
}
