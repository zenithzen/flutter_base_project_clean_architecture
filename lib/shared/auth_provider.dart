import 'package:flutter_base_project/shared/service/secure_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthProvider extends StateNotifier<bool> {
  final SecureStorageService storageService;
  AuthProvider(this.storageService) : super(false) {
    loadLoginStatus();
  }

  Future<void> loadLoginStatus() async {
    final isLoggedIn = await storageService.getAuthStatus();
    state = isLoggedIn;
  }

  Future<void> login() async {
    await storageService.saveAuthStatus(true);
    state = true;
  }

  Future<void> logout() async {
    await storageService.clearAuthStatus();
    state = false;
  }
}

final authProvider = StateNotifierProvider<AuthProvider, bool>((ref) {
  final storageService = ref.read(secureStorageProvider);
  return AuthProvider(storageService);
});
