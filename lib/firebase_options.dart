import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;

      case TargetPlatform.iOS:
        throw UnsupportedError('iOS is not configured');

      case TargetPlatform.macOS:
        throw UnsupportedError('macOS is not configured');

      case TargetPlatform.windows:
        throw UnsupportedError('Windows is not configured');

      case TargetPlatform.linux:
        throw UnsupportedError('Linux is not configured');

      default:
        throw UnsupportedError('Platform not supported');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA71OmRFKFn1M1DgtOSAbOEwbqa5QfctcQ',
    appId: '1:802907269437:web:e0ecfb1e4173cf3c07fd54',
    messagingSenderId: '802907269437',
    projectId: 'assessment-3-75312',
    authDomain: 'assessment-3-75312.firebaseapp.com',
    databaseURL: 'https://assessment-3-75312-default-rtdb.firebaseio.com',
    storageBucket: 'assessment-3-75312.firebasestorage.app',
    measurementId: 'G-LXZB8VJVG0',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDFKNYir-ibFTXwLiHpSZqucE2d3yig0PY',
    appId: '1:802907269437:android:1f66bc79d0fa5a6807fd54',
    messagingSenderId: '802907269437',
    projectId: 'assessment-3-75312',
    databaseURL: 'https://assessment-3-75312-default-rtdb.firebaseio.com',
    storageBucket: 'assessment-3-75312.firebasestorage.app',
  );
}
