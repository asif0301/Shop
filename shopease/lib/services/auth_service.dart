part of '../main.dart';

class AuthService {
  AuthService(this.firebaseStatus);

  final FirebaseStatus firebaseStatus;

  Stream<User?> authStateChanges() {
    if (!firebaseStatus.isConnected) return const Stream<User?>.empty();
    return FirebaseAuth.instance.authStateChanges();
  }

  Future<void> signIn(String email, String password) {
    return FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signUp(String email, String password) {
    return FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signOut() async {
    if (firebaseStatus.isConnected) {
      await FirebaseAuth.instance.signOut();
    }
  }
}
