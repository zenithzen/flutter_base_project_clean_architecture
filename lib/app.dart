import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/localization/language_provider.dart';
import 'package:flutter_base_project/core/routes/app_router.dart';
import 'package:flutter_base_project/core/routes/route_paths.dart';
import 'package:flutter_base_project/core/theme/theme_provider.dart';
import 'package:flutter_base_project/core/theme/app_theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          lang.appName,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Text(lang.welcome, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref.read(languageProvider.notifier).toggleLanguage();
              },
              child: Text(lang.changeLanguage),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref.read(themeProvider.notifier).toggleTheme();
              },
              child: Text(lang.changeTheme),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.go(RoutePaths.details);
              },
              child: const Text('Go to Details'),
            ),
          ],
        ),
      ),
    );
  }
}
