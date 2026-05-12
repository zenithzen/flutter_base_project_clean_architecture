import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/localization/language_provider.dart';
import 'package:flutter_base_project/core/theme/theme_provider.dart';
import 'package:flutter_base_project/l10n/app_localizations.dart';
import 'package:flutter_base_project/shared/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsTabScreen extends ConsumerWidget {
  const SettingsTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          lang.navSettings,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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
                ref.read(authProvider.notifier).logout();
              },
              child: Text(lang.signOut),
            ),
          ],
        ),
      ),
    );
  }
}
