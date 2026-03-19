import 'package:isx_test/core/exceptions/app_error_code.dart';
import 'package:isx_test/l10n/app_localizations.dart';

String resolveAppErrorMessage({
  required AppLocalizations l10n,
  required AppErrorCode? errorCode,
}) {
  return switch (errorCode) {
    AppErrorCode.favoritesSaveError => l10n.favoritesSaveErrorToast,
    _ => l10n.loadErrorBody,
  };
}
