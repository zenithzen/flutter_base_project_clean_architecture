import 'package:flutter_base_project/shared/password_hasher.dart';
import 'package:flutter_base_project/shared/service/secure_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final bool isLoggedIn;
  final String? email;

  const AuthState({this.isLoggedIn = false, this.email});
}

enum AuthMessageCode {
  success,
  accountExists,
  wrongCredentials,
  noAccount,
  invalidEmail,
  passwordMismatch,
  passwordTooShort,
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this.storageService) : super(const AuthState()) {
    loadLoginStatus();
  }

  static const int minPasswordLength = 8;

  final SecureStorageService storageService;

  static bool isValidEmailFormat(String value) {
    final trimmed = value.trim();
    return trimmed.isNotEmpty &&
        RegExp(r'^[\w.\+-]+@[\w.-]+\.\w{2,}$').hasMatch(trimmed);
  }

  Future<void> loadLoginStatus() async {
    final isLoggedIn = await storageService.getAuthStatus();
    final email =
        isLoggedIn ? await storageService.readRegisteredEmail() : null;
    state = AuthState(isLoggedIn: isLoggedIn, email: email);
  }

  Future<AuthMessageCode> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    final trimmed = email.trim();
    if (!_isValidEmail(trimmed)) {
      return AuthMessageCode.invalidEmail;
    }
    if (password.length < minPasswordLength) {
      return AuthMessageCode.passwordTooShort;
    }
    if (password != confirmPassword) {
      return AuthMessageCode.passwordMismatch;
    }
    if (await storageService.hasCredentials()) {
      return AuthMessageCode.accountExists;
    }
    final normalized = trimmed.toLowerCase();
    final salt = PasswordHasher.generateSalt();
    final hash = PasswordHasher.hashPassword(password, salt);
    await storageService.saveCredentials(
      email: normalized,
      saltBase64: salt,
      hashBase64: hash,
    );
    await storageService.saveAuthStatus(true);
    state = AuthState(isLoggedIn: true, email: normalized);
    return AuthMessageCode.success;
  }

  Future<AuthMessageCode> login(String email, String password) async {
    final trimmed = email.trim();
    if (!_isValidEmail(trimmed)) {
      return AuthMessageCode.invalidEmail;
    }
    final creds = await storageService.readCredentials();
    if (creds == null) {
      return AuthMessageCode.noAccount;
    }
    final normalized = trimmed.toLowerCase();
    if (normalized != creds.email.toLowerCase()) {
      return AuthMessageCode.wrongCredentials;
    }
    if (!PasswordHasher.verify(password, creds.saltBase64, creds.hashBase64)) {
      return AuthMessageCode.wrongCredentials;
    }
    await storageService.saveAuthStatus(true);
    state = AuthState(isLoggedIn: true, email: creds.email);
    return AuthMessageCode.success;
  }

  Future<void> logout() async {
    await storageService.clearSession();
    state = const AuthState();
  }

  bool _isValidEmail(String email) {
    return isValidEmailFormat(email);
  }
}

final authProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final storageService = ref.read(secureStorageProvider);
  return AuthNotifier(storageService);
});
