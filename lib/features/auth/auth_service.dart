import 'package:firebase_auth/firebase_auth.dart';
import '../../core/firebase_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseService.auth;

  // AUTH STATE
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // SIGN UP
  Future<User?> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user;
    } on FirebaseAuthException catch (e) {
      throw _handleError(e);
    }
  }

  // LOGIN
  Future<User?> login({
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user;
    } on FirebaseAuthException catch (e) {
      throw _handleError(e);
    }
  }

  // LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
  }

  // ERROR HANDLER
  String _handleError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found for this email';
      case 'wrong-password':
        return 'Incorrect password';
      case 'email-already-in-use':
        return 'Email already in use';
      case 'weak-password':
        return 'Password is too weak';
      case 'invalid-email':
        return 'Invalid email address';
      default:
        return 'Something went wrong';
    }
  }
}