import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
class SecureStorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  static const authKey="is_logged_in";
  Future<void> saveAuthStatus(bool isLoggedIn) async {
    await _storage.write(key: authKey, value: isLoggedIn.toString());
  }
  Future<bool> getAuthStatus() async {
    String? value = await _storage.read(key: authKey);
    return value == 'true';
  }
  Future<void> clearAuthStatus() async {
    await _storage.delete(key: authKey);
  }
}
final secureStorageProvider =
    Provider<SecureStorageService>(
  (ref) {
    return SecureStorageService();
  },
);