import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyC0ajbTVlQnLAHhZhKPgPEic0S6aBtt9oY",
            authDomain: "ahama-28b9c.firebaseapp.com",
            projectId: "ahama-28b9c",
            storageBucket: "ahama-28b9c.firebasestorage.app",
            messagingSenderId: "820466176026",
            appId: "1:820466176026:web:8752e1e098f66b72ccc1a3",
            measurementId: "G-Y775RK30L8"));
  } else {
    await Firebase.initializeApp();
  }
}
