import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hot_picks/screens/login_screen.dart';
import 'package:hot_picks/screens/home_screen.dart';
import 'package:hot_picks/services/auth_service.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  //final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // While waiting for the authentication state to be determined show loading indicator
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          // Logged in
          return HomeScreen();
        } else {
          // Not logged in
          return const LoginScreen();
        }
      },
    );
  }
}