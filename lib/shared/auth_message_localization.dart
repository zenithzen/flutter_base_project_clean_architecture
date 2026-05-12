import 'package:flutter_base_project/l10n/app_localizations.dart';
import 'package:flutter_base_project/shared/auth_provider.dart';

extension AuthMessageLocalization on AuthMessageCode {
  String? localizedMessage(AppLocalizations lang) {
    switch (this) {
      case AuthMessageCode.success:
        return null;
      case AuthMessageCode.accountExists:
        return lang.errorAccountExists;
      case AuthMessageCode.wrongCredentials:
        return lang.errorWrongCredentials;
      case AuthMessageCode.noAccount:
        return lang.errorNoAccount;
      case AuthMessageCode.invalidEmail:
        return lang.errorInvalidEmail;
      case AuthMessageCode.passwordMismatch:
        return lang.errorPasswordMismatch;
      case AuthMessageCode.passwordTooShort:
        return lang.errorPasswordTooShort;
    }
  }
}
