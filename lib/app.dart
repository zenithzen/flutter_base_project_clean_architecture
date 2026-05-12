import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/localization/language_provider.dart';
import 'package:flutter_base_project/core/routes/app_router.dart';
import 'package:flutter_base_project/core/theme/app_theme.dart';
import 'package:flutter_base_project/core/theme/theme_provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'l10n/app_localizations.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(languageProvider);
    final themeMode = ref.watch(themeProvider);
    final appRouter = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'Flutter Base Project',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('ar')],
    );
  }
}
