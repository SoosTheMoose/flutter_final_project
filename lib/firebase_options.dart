import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return FirebaseOptions(
        apiKey: "AIzaSyAfd84o_QWHVxpVRICwRRR44OQFk_gCle8",
        authDomain: "habbit-login.firebaseapp.com",
        projectId: "habbit-login",
        storageBucket: "habbit-login.firebasestorage.app",
        messagingSenderId: "622634791476",
        appId: "1:622634791476:web:6d5a4c9b3171bb6ad0d061",
        measurementId: "G-ZRZ9Q2Z1J9",
      );
    }

    return const FirebaseOptions(
      apiKey: '',
      appId: '',
      messagingSenderId: '',
      projectId: '',
      storageBucket: '',
    );
  }
}
