// lib/core/firebase/firebase_options.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Options Firebase pour chaque plateforme
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    // Android
    return android;
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyDhcQUCWnl4nRIwhZfoZA1_dA32oA7mqBI",
    appId: "1:729080154962:android:571481cb58b7a3c8f5c88b",
    messagingSenderId: "729080154962",
    projectId: "projet-utore-2026",
    storageBucket: "projet-utore-2026.firebasestorage.app",
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyDhcQUCWnl4nRIwhZfoZA1_dA32oA7mqBI",
    appId: "1:729080154962:web:your_web_app_id",
    messagingSenderId: "729080154962",
    projectId: "projet-utore-2026",
    storageBucket: "projet-utore-2026.firebasestorage.app",
  );

  // Ajoute iOS/macOS si nécessaire
  // static const FirebaseOptions ios = FirebaseOptions(...);
  // static const FirebaseOptions macos = FirebaseOptions(...);
}
