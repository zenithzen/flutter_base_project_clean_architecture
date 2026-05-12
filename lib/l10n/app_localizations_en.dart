// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Flutter Base Project';

  @override
  String get login => 'Login';

  @override
  String get welcome => 'Welcome';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get changeTheme => 'Change Theme';

  @override
  String get goToDetails => 'Go to Details';

  @override
  String get signIn => 'Sign In';

  @override
  String get signOut => 'Sign Out';

  @override
  String get navHome => 'Home';

  @override
  String get navSettings => 'Settings';

  @override
  String get registerTitle => 'Create account';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get createAccount => 'Create account';

  @override
  String get linkNeedAccount => 'Need an account? Register';

  @override
  String get linkHaveAccount => 'Already have an account? Sign in';

  @override
  String get errorAccountExists =>
      'An account is already registered on this device.';

  @override
  String get errorWrongCredentials => 'Email or password is incorrect.';

  @override
  String get errorNoAccount => 'No account found. Please register first.';

  @override
  String get errorInvalidEmail => 'Enter a valid email address.';

  @override
  String get errorPasswordMismatch => 'Passwords do not match.';

  @override
  String get errorPasswordTooShort => 'Password must be at least 8 characters.';

  @override
  String get errorFieldRequired => 'This field is required.';
}
