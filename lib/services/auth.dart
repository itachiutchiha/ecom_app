import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthBase {
  User? get currentUser;
  Future<User?> loginWhitEmailAndPassword({required email, required password});
  Future<User?> signUpWhitEmailAndPassword({required email, required password});
  Stream<User?> authStateChange();
  void logOut();
}

class Auth extends AuthBase {
  final _firebaseAuth = FirebaseAuth.instance;

  @override
  Future<User?> loginWhitEmailAndPassword({
    required email,
    required password,
  }) async {
    final user = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return user.user;
  }

  @override
  Future<User?> signUpWhitEmailAndPassword({
    required email,
    required password,
  }) async {
    final user = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return user.user;
  }

  @override
  // TODO: implement currentUser
  User? get currentUser => _firebaseAuth.currentUser;

  @override
  Stream<User?> authStateChange() {
    return _firebaseAuth.authStateChanges();
  }

  void logOut() {
    print("log out");
    _firebaseAuth.signOut();
  }
}
