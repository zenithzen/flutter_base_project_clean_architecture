import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/routes/route_paths.dart';
import 'package:flutter_base_project/l10n/app_localizations.dart';
import 'package:flutter_base_project/shared/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerWidget {
   LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await ref.read(authProvider.notifier).login();
            final isLoggedIn = ref.read(authProvider);
            debugPrint('isLoggedIn after login: $isLoggedIn');
            if (context.mounted) {
              context.go(RoutePaths.home);
            }
          },
          child: Text(lang.signIn),
        ),
      ),
    );
  }
}
