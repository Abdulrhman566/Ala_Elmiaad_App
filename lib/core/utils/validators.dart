import '../../l10n/app_localizations.dart';
import '../constants/app_constants.dart';

typedef FieldValidator = String? Function(String? value);

abstract final class Validators {
  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static FieldValidator required(AppLocalizations l10n) => (value) =>
      (value == null || value.trim().isEmpty) ? l10n.fieldRequired : null;

  static FieldValidator email(AppLocalizations l10n) => (value) {
        if (value == null || value.trim().isEmpty) return l10n.fieldRequired;
        return _email.hasMatch(value.trim()) ? null : l10n.invalidEmail;
      };

  static FieldValidator password(AppLocalizations l10n) => (value) {
        if (value == null || value.isEmpty) return l10n.fieldRequired;
        return value.length < AppConstants.minPasswordLength
            ? l10n.passwordTooShort(AppConstants.minPasswordLength)
            : null;
      };

  static FieldValidator confirmPassword(
    AppLocalizations l10n,
    String Function() original,
  ) =>
      (value) {
        if (value == null || value.isEmpty) return l10n.fieldRequired;
        return value == original() ? null : l10n.passwordsMismatch;
      };
}
