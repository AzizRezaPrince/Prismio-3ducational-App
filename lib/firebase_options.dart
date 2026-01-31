// File generated for Firebase configuration
// flutterfire configure equivalent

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
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDhsI83DEPQLMK5K6JBTzzNf98AgcMMdQs',
    appId: '1:717310258066:web:cf8904bcbc730720676f4b',
    messagingSenderId: '717310258066',
    projectId: 'prismio-prince',
    authDomain: 'prismio-prince.firebaseapp.com',
    storageBucket: 'prismio-prince.firebasestorage.app',
    measurementId: 'G-JCCW4N2JNE',
  );

  // Android Firebase options from google-services.json
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDwn5aailCuJ5ivhCWjtb85zrnBScY19Ro',
    appId: '1:717310258066:android:2d59338f589809c8676f4b',
    messagingSenderId: '717310258066',
    projectId: 'prismio-prince',
    storageBucket: 'prismio-prince.firebasestorage.app',
  );

  // TODO: Add your iOS Firebase options from GoogleService-Info.plist
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY',
    appId: 'YOUR_IOS_APP_ID',
    messagingSenderId: '717310258066',
    projectId: 'prismio-prince',
    storageBucket: 'prismio-prince.firebasestorage.app',
    iosBundleId: 'com.example.prismio',
  );

  // TODO: Add your macOS Firebase options
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'YOUR_MACOS_API_KEY',
    appId: 'YOUR_MACOS_APP_ID',
    messagingSenderId: '717310258066',
    projectId: 'prismio-prince',
    storageBucket: 'prismio-prince.firebasestorage.app',
    iosBundleId: 'com.example.prismio',
  );

  // TODO: Add your Windows Firebase options
  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'YOUR_WINDOWS_API_KEY',
    appId: 'YOUR_WINDOWS_APP_ID',
    messagingSenderId: '717310258066',
    projectId: 'prismio-prince',
    storageBucket: 'prismio-prince.firebasestorage.app',
  );
}
