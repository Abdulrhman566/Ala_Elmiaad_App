import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// تنسيق الأرقام والتواريخ حسب لغة التطبيق الحالية.
class AppFormat {
  AppFormat(this.localeCode, this.l10n);

  factory AppFormat.of(BuildContext context) => AppFormat(
        Localizations.localeOf(context).languageCode,
        AppLocalizations.of(context),
      );

  final String localeCode;
  final AppLocalizations l10n;

  String number(num value) => NumberFormat.decimalPattern(localeCode).format(value);

  String km(int value) => l10n.kmValue(number(value));

  String money(num value) =>
      l10n.moneyValue(NumberFormat('#,##0.##', localeCode).format(value));

  String date(DateTime value) => DateFormat.yMMMd(localeCode).format(value);

  String monthYear(DateTime value) => DateFormat.yMMMM(localeCode).format(value);
}

extension AppFormatContext on BuildContext {
  AppFormat get fmt => AppFormat.of(this);
}
