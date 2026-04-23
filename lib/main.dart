import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAz-cQKlcTWrVeWQtKOMXcnxPjAZPTM7OI",
      authDomain: "italian-garoua.firebaseapp.com",
      projectId: "italian-garoua",
      storageBucket: "italian-garoua.firebasestorage.app",
      messagingSenderId: "833546222411",
      appId: "1:833546222411:web:721b386373201d3da2c6ce",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Corso Italiano Garoua',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HomePage(),
    );
  }
}