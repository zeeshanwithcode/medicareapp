// Firebase configuration for MediCare App
// Project: medihealthai-9dfa4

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
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return web;
      case TargetPlatform.linux:
        return web;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // ══════════════════════════════════════════════════════════════════
  // ── WEB CONFIG ──
  // ──────────────────────────────────────────────────────────────────
  // 🔴 YOU MUST ADD A WEB APP IN FIREBASE CONSOLE TO GET THE WEB API KEY
  //    Firebase Console → Project Settings → Add App → Web (</>)
  //    Then replace 'YOUR_WEB_API_KEY' below with the apiKey value
  // ══════════════════════════════════════════════════════════════════
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAZTob9XNAO-w8HojjQTmJK1x0ywO4B_D8',
    appId: '1:518265673853:web:126765ba0d9caecd26f914',
    messagingSenderId: '518265673853',
    projectId: 'medihealthai-9dfa4',
    authDomain: 'medihealthai-9dfa4.firebaseapp.com',
    storageBucket: 'medihealthai-9dfa4.firebasestorage.app',
    measurementId: 'G-3TWF6X139E',
  );

  // ══════════════════════════════════════════════════════════════════
  // ── ANDROID CONFIG (already filled from google-services.json) ──
  // ══════════════════════════════════════════════════════════════════
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBFVGb8QHw_zf5bQGyvvEJx0zbQZSJrSqs',
    appId: '1:518265673853:android:6a17607ca5e52ac226f914',
    messagingSenderId: '518265673853',
    projectId: 'medihealthai-9dfa4',
    storageBucket: 'medihealthai-9dfa4.firebasestorage.app',
  );

  // ── iOS (fill only if targeting iOS) ──
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBFVGb8QHw_zf5bQGyvvEJx0zbQZSJrSqs',
    appId: '1:518265673853:android:6a17607ca5e52ac226f914',
    messagingSenderId: '518265673853',
    projectId: 'medihealthai-9dfa4',
    storageBucket: 'medihealthai-9dfa4.firebasestorage.app',
    iosBundleId: 'com.example.medicareapp',
  );

  // ── macOS ──
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBFVGb8QHw_zf5bQGyvvEJx0zbQZSJrSqs',
    appId: '1:518265673853:android:6a17607ca5e52ac226f914',
    messagingSenderId: '518265673853',
    projectId: 'medihealthai-9dfa4',
    storageBucket: 'medihealthai-9dfa4.firebasestorage.app',
    iosBundleId: 'com.example.medicareapp',
  );
}
