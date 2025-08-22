import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hot_picks/firebase_options.dart';
import 'package:hot_picks/screens/home_screen.dart';
import 'package:hot_picks/screens/login_screen.dart';
import 'package:hot_picks/services/auth_gate.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hot Picks',
      debugShowCheckedModeBanner: false,
      home: const AuthGate(),
      routes:{
        '/home': (context) =>  HomeScreen(),
        '/login': (context) => const LoginScreen(),
      }
    );
  }
}
