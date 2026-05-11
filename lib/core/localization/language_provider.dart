import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'locale_constants.dart';
class LanguageNotifier extends StateNotifier<Locale> {
  LanguageNotifier() : super(LocaleConstants.english);

  void changeLanguage(Locale locale) {
    state = locale;
  }
  void toggleLanguage() {
    if (state == LocaleConstants.english) {
      state = LocaleConstants.arabic;
    } else {
      state = LocaleConstants.english;
    }
  }
}
final languageProvider = StateNotifierProvider<LanguageNotifier, Locale>((ref) {
  return LanguageNotifier();
}); 