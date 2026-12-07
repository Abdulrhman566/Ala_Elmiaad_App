import 'package:material_ui/material_ui.dart';

import '../error/error_localizer.dart';
import '../error/result.dart';
import 'confirm_dialog.dart';
import '../utils/l10n_extension.dart';

/// بيرجع true لو العملية نجحت، وإلا بيعرض الخطأ ويرجع false.
bool handleResult(BuildContext context, Result<void> result) {
  if (result case Err<void>(:final failure)) {
    context.showMessage(failure.key.message(context.l10n));
    return false;
  }
  return true;
}
