import 'package:ala_elmiaad_app/l10n/app_localizations.dart';

import 'failures.dart';

extension ErrorKeyL10n on ErrorKey {
  String message(AppLocalizations l10n) => switch (this) {
        ErrorKey.invalidEmail => l10n.errInvalidEmail,
        ErrorKey.userDisabled => l10n.errUserDisabled,
        ErrorKey.userNotFound => l10n.errUserNotFound,
        ErrorKey.wrongPassword => l10n.errWrongPassword,
        ErrorKey.emailInUse => l10n.errEmailInUse,
        ErrorKey.weakPassword => l10n.errWeakPassword,
        ErrorKey.network => l10n.errNetwork,
        ErrorKey.tooManyRequests => l10n.errTooManyRequests,
        ErrorKey.permission => l10n.errPermission,
        ErrorKey.operationNotAllowed => l10n.errOperationNotAllowed,
        ErrorKey.cache => l10n.errCache,
        ErrorKey.invalidOdometer => l10n.errInvalidOdometer,
        ErrorKey.unknown => l10n.errUnknown,
      };
}
