// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'مشروع فلاتر الأساسي';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get welcome => 'مرحبا';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String get changeTheme => 'تغيير الموضوع';

  @override
  String get goToDetails => 'انتقل إلى التفاصيل';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get linkNeedAccount => 'ليس لديك حساب؟ سجّل';

  @override
  String get linkHaveAccount => 'لديك حساب بالفعل؟ سجّل الدخول';

  @override
  String get errorAccountExists => 'يوجد حساب مسجّل مسبقاً على هذا الجهاز.';

  @override
  String get errorWrongCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errorNoAccount => 'لا يوجد حساب. يرجى التسجيل أولاً.';

  @override
  String get errorInvalidEmail => 'أدخل بريداً إلكترونياً صالحاً.';

  @override
  String get errorPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get errorPasswordTooShort =>
      'يجب أن تكون كلمة المرور 8 أحرف على الأقل.';

  @override
  String get errorFieldRequired => 'هذا الحقل مطلوب.';
}
