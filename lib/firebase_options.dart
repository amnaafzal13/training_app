// lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - please re-run flutterfire configure.',
        );
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // Fixed Web Configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCt7bGYaOG4nfY0nkOxnOKUGzffwOy9qKY',
    authDomain: 'haiderconsultant.firebaseapp.com',
    databaseURL: 'https://haiderconsultant-default-rtdb.firebaseio.com',
    projectId: 'haiderconsultant',
    storageBucket: 'haiderconsultant.firebasestorage.app',
    messagingSenderId: '237176168591',
    appId: '1:237176168591:web:ff5905ce49543a346710fa',
    measurementId: 'G-M2J64JHYK6',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCcf1xPgsHhBvMkw70_HM63mRfhlgREI',
    appId: '1:237176168591:android:249331a277a3ef076710fa',
    messagingSenderId: '237176168591',
    projectId: 'haiderconsultant',
    storageBucket: 'haiderconsultant.firebasestorage.app',
    databaseURL: 'https://haiderconsultant-default-rtdb.firebaseio.com',
  );
}
