part of '../main.dart';

class FirebaseBootstrap {
  static Future<FirebaseStatus> start() async {
    try {
      await Firebase.initializeApp();
      return const FirebaseStatus(
        isConnected: true,
        message: 'Firebase connected',
      );
    } catch (error) {
      return FirebaseStatus(
        isConnected: false,
        message: 'Demo mode: add Firebase config to sync products and orders.',
        error: error.toString(),
      );
    }
  }
}
