import 'package:flutter/material.dart';
import 'package:hot_picks/services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  
  final authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.logoutOfGoogle();
            },
          ),
        ],
      ),
      body: Center(
        child: Text("Welcome, ${authService.displayName}!"),
      )
    );
  }
}
