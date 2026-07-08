import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

abstract class AuthBase {
  User? get currentUser;
  Future<User?> loginWithEmailAndPassword({
    required String email,
    required String password,
  });
  Future<User?> signUpWithEmailAndPassword({
    required String email,
    required String password,
  });
  Stream<User?> authStateChange();
  Future<void> logOut();
}

class Auth extends AuthBase {
  final _firebaseAuth = FirebaseAuth.instance;

  @override
  Future<User?> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      debugPrint('User logged in successfully: ${userCredential.user?.email}');
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      debugPrint('Login error: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('Unexpected login error: $e');
      rethrow;
    }
  }

  @override
  Future<User?> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      debugPrint('User signed up successfully: ${userCredential.user?.email}');
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      debugPrint('Sign up error: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('Unexpected sign up error: $e');
      rethrow;
    }
  }

  @override
  User? get currentUser => _firebaseAuth.currentUser;

  @override
  Stream<User?> authStateChange() {
    return _firebaseAuth.authStateChanges();
  }

  @override
  Future<void> logOut() async {
    try {
      await _firebaseAuth.signOut();
      debugPrint('User logged out successfully');
    } on FirebaseAuthException catch (e) {
      debugPrint('Logout error: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('Unexpected logout error: $e');
      rethrow;
    }
  }
}
