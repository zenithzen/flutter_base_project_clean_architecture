import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Salts and hashes passwords for local-only storage (SHA-256).
class PasswordHasher {
  PasswordHasher._();

  static String generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return base64Encode(bytes);
  }

  static String hashPassword(String password, String saltBase64) {
    final salt = base64Decode(saltBase64);
    final passBytes = utf8.encode(password);
    final digest = sha256.convert([...salt, ...passBytes]);
    return base64Encode(digest.bytes);
  }

  static bool verify(String password, String saltBase64, String hashBase64) {
    return hashPassword(password, saltBase64) == hashBase64;
  }
}
