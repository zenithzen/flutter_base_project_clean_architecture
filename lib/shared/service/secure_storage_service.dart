import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StoredCredentials {
  final String email;
  final String saltBase64;
  final String hashBase64;

  const StoredCredentials({
    required this.email,
    required this.saltBase64,
    required this.hashBase64,
  });
}

class SecureStorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const authKey = 'is_logged_in';
  static const registeredEmailKey = 'registered_email';
  static const passwordSaltKey = 'password_salt';
  static const passwordHashKey = 'password_hash';

  Future<void> saveAuthStatus(bool isLoggedIn) async {
    await _storage.write(key: authKey, value: isLoggedIn.toString());
  }

  Future<bool> getAuthStatus() async {
    final value = await _storage.read(key: authKey);
    return value == 'true';
  }

  /// Clears only the session flag so the user can sign in again without re-registering.
  Future<void> clearSession() async {
    await _storage.delete(key: authKey);
  }

  Future<bool> hasCredentials() async {
    final email = await _storage.read(key: registeredEmailKey);
    return email != null && email.isNotEmpty;
  }

  Future<StoredCredentials?> readCredentials() async {
    final email = await _storage.read(key: registeredEmailKey);
    final salt = await _storage.read(key: passwordSaltKey);
    final hash = await _storage.read(key: passwordHashKey);
    if (email == null ||
        email.isEmpty ||
        salt == null ||
        salt.isEmpty ||
        hash == null ||
        hash.isEmpty) {
      return null;
    }
    return StoredCredentials(
      email: email,
      saltBase64: salt,
      hashBase64: hash,
    );
  }

  Future<String?> readRegisteredEmail() async {
    return _storage.read(key: registeredEmailKey);
  }

  Future<void> saveCredentials({
    required String email,
    required String saltBase64,
    required String hashBase64,
  }) async {
    await _storage.write(key: registeredEmailKey, value: email);
    await _storage.write(key: passwordSaltKey, value: saltBase64);
    await _storage.write(key: passwordHashKey, value: hashBase64);
  }
}

final secureStorageProvider = Provider<SecureStorageService>(
  (ref) => SecureStorageService(),
);
