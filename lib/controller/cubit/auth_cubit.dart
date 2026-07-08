import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthBase authService;
  AuthCubit({required this.authService}) : super(AuthInitialState());

  Future<void> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());
    try {
      final User? user = await authService.loginWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (user == null) {
        emit(AuthFailureState(error: 'Login failed: User is null'));
      } else {
        emit(AuthSuccedState(user: user));
      }
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase auth error during login: ${e.message}');
      emit(AuthFailureState(error: e.message ?? 'Login failed'));
    } catch (e) {
      debugPrint('Unexpected error during login: $e');
      emit(AuthFailureState(error: 'An unexpected error occurred'));
    }
  }

  Future<void> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(AuthLoadingState());
    try {
      final User? user = await authService.signUpWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (user == null) {
        emit(AuthFailureState(error: 'Sign up failed: User is null'));
      } else {
        // Save user profile to Firestore
        final db = FirebaseFirestore.instance;
        try {
          await db.collection('users').doc(user.uid).set({
            'name': name,
            'email': email,
            'createdAt': DateTime.now(),
          });
          debugPrint('User profile created in Firestore: ${user.uid}');
          emit(AuthSuccedState(user: user));
        } catch (firestoreError) {
          debugPrint('Error creating user profile: $firestoreError');
          // Optionally delete the user account if profile creation fails
          // await user.delete();
          emit(AuthFailureState(
              error: 'Failed to create user profile: $firestoreError'));
        }
      }
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase auth error during sign up: ${e.message}');
      emit(AuthFailureState(error: e.message ?? 'Sign up failed'));
    } catch (e) {
      debugPrint('Unexpected error during sign up: $e');
      emit(AuthFailureState(error: 'An unexpected error occurred'));
    }
  }

  Future<void> logOut() async {
    try {
      await authService.logOut();
      emit(AuthInitialState());
    } catch (e) {
      debugPrint('Error during logout: $e');
      emit(AuthFailureState(error: 'Logout failed: $e'));
    }
  }
}
