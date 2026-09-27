// Firebase configuration placeholder for open-source contributors.
//
// The original project credentials have been intentionally removed.
// You must generate your own firebase_options.dart using the FlutterFire CLI.
//
// Setup:
//   1. Create a Firebase project at https://console.firebase.google.com
//   2. Enable Authentication (Email/Password, Google Sign-In, Apple Sign-In)
//   3. Enable Firestore Database and Firebase Storage
//   4. Install FlutterFire CLI:
//        dart pub global activate flutterfire_cli
//   5. Run in this project root:
//        flutterfire configure
//
// See docs/OSS_READINESS.md for full contributor setup instructions.
//
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return _notConfigured('web');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return _notConfigured('android');
      case TargetPlatform.iOS:
        return _notConfigured('ios');
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // ignore: dead_code
  static FirebaseOptions _notConfigured(String platform) {
    throw UnsupportedError(
      'Firebase is not configured for $platform. '
      'Run `flutterfire configure` to generate firebase_options.dart. '
      'See docs/OSS_READINESS.md for setup instructions.',
    );
  }
}
