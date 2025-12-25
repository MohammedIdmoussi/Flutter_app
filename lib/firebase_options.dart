import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyC0re1Qn4mYNKfpKZxWwYIY7fEV1YBYreE',
    appId: '1:8138153244:web:521fe67ac797fcc0606ed9',
    messagingSenderId: '8138153244',
    projectId: 'car-for-rent-25259',
    authDomain: 'car-for-rent-25259.firebaseapp.com',
    storageBucket: 'car-for-rent-25259.firebasestorage.app',
    measurementId: 'G-LXJL2R9D1R',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: '1:YOUR_APP_ID:android:YOUR_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'car-for-rent-25259',
    storageBucket: 'car-for-rent-25259.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY',
    appId: '1:YOUR_APP_ID:ios:YOUR_IOS_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'car-for-rent-25259',
    storageBucket: 'car-for-rent-25259.appspot.com',
    iosBundleId: 'com.example.carsForRent',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'YOUR_MACOS_API_KEY',
    appId: '1:YOUR_APP_ID:macos:YOUR_MACOS_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'car-for-rent-25259',
    storageBucket: 'car-for-rent-25259.appspot.com',
    iosBundleId: 'com.example.carsForRent',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'YOUR_WINDOWS_API_KEY',
    appId: '1:YOUR_APP_ID:web:YOUR_WINDOWS_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'car-for-rent-25259',
    authDomain: 'car-for-rent-25259.firebaseapp.com',
    storageBucket: 'car-for-rent-25259.appspot.com',
  );
}