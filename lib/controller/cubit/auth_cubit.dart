import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthBase authService;
  AuthCubit({required this.authService}) : super(AuthInitialState());

  void loginWhitEmailAndPassword({
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());
    try {
      final User? user = await authService.loginWhitEmailAndPassword(
        email: email,
        password: password,
      );
      if (user == null) {
        emit(AuthFailureState(error: 'error happened'));
      } else {
        emit(AuthSuccedState(user: user));
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthFailureState(error: e.message ?? "login Failed"));
    }
  }

  void signUpWhitEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(AuthLoadingState());
    try {
      final User? user = await authService.signUpWhitEmailAndPassword(
        email: email,
        password: password,
      );
      final db = FirebaseFirestore.instance;
      if (user == null) {
        emit(AuthFailureState(error: 'error happened'));
      } else {
        await db.collection('users').doc(user.uid).set({
          "name": name,
          'email': email,
        });
        emit(AuthSuccedState(user: user));
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthFailureState(error: e.message ?? "sign up Failed"));
    }
  }

  void logOut() {
    authService.logOut();
  }
}
