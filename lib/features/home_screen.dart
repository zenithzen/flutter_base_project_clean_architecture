import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/routes/route_paths.dart';
import 'package:flutter_base_project/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(lang.welcome, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.push(RoutePaths.detailsWithId('101'));
              },
              child: Text(lang.goToDetails),
            ),
          ],
        ),
      ),
    );
  }
}
