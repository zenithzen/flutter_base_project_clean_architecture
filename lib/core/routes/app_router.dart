import 'package:flutter/material.dart';
import 'package:flutter_base_project/features/login_screen.dart';
import 'package:flutter_base_project/features/registration_screen.dart';
import 'package:flutter_base_project/shared/auth_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_base_project/features/splash_screen.dart';
import 'package:flutter_base_project/features/details_screen.dart';
import 'package:flutter_base_project/features/home_screen.dart';
import 'package:flutter_base_project/features/settings_tab_screen.dart';
import 'package:flutter_base_project/features/shell/app_shell.dart';
import 'route_names.dart';
import 'route_paths.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RouterNotifier extends ChangeNotifier {
  void refresh() {
    notifyListeners();
  }
}

final routerNotifier = RouterNotifier();
final appRouterProvider = Provider<GoRouter>((ref) {
  ref.listen(authProvider, (previous, next) {
    routerNotifier.refresh();
  });
  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: routerNotifier,
    redirect: (context, state) {
      final isLoggedIn = ref.read(authProvider).isLoggedIn;
      final isGoingToLogin = state.matchedLocation == RoutePaths.login;
      final isGoingToRegister = state.matchedLocation == RoutePaths.register;
      final isGoingToSplash = state.matchedLocation == RoutePaths.splash;
      if (!isLoggedIn &&
          !isGoingToLogin &&
          !isGoingToRegister &&
          !isGoingToSplash) {
        return RoutePaths.login;
      }
      if (isLoggedIn &&
          (isGoingToLogin || isGoingToRegister || isGoingToSplash)) {
        return RoutePaths.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        name: RouteNames.splash,
        path: RoutePaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: RouteNames.home,
                path: RoutePaths.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: RouteNames.settings,
                path: RoutePaths.settings,
                builder: (context, state) => const SettingsTabScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        name: RouteNames.details,
        path: RoutePaths.details,
        builder: (context, state) {
          final data = state.pathParameters['data'] ?? 'No Data';
          return DetailsScreen(data: data);
        },
      ),
      GoRoute(
        name: RouteNames.login,
        path: RoutePaths.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: RouteNames.register,
        path: RoutePaths.register,
        builder: (context, state) => const RegistrationScreen(),
      ),
    ],
  );
});
