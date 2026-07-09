part of '../main.dart';

class FirebaseStatus {
  const FirebaseStatus({
    required this.isConnected,
    required this.message,
    this.error,
  });

  final bool isConnected;
  final String message;
  final String? error;
}
