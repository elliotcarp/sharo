import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyBhEsmHCOtb2R1iXalMJvT03dZXfUPZ3W4",
            authDomain: "workapp-6774b.firebaseapp.com",
            projectId: "workapp-6774b",
            storageBucket: "workapp-6774b.firebasestorage.app",
            messagingSenderId: "665663501174",
            appId: "1:665663501174:web:0089d3b0777394048d0057"));
  } else {
    await Firebase.initializeApp();
  }
}
