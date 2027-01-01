import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

/// Logique d'authentification. Retourne null si tout va bien.
class AuthController {
  final AuthService _service = AuthService();

  Future<String?> login(String email, String password) async {
    if (email.trim().isEmpty || password.isEmpty) {
      return 'Please fill in all fields';
    }
    try {
      await _service.signIn(email.trim(), password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Login failed';
    }
  }

  Future<String?> register(String name, String email, String password) async {
    try {
      await _service.signUp(name.trim(), email.trim(), password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Registration failed';
    }
  }
}