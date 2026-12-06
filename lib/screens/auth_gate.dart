import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService.changements,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final utilisateur = snapshot.data;
        if (utilisateur == null) return const LoginScreen();
        // La clé force un nouvel accueil à chaque compte (pour relire le rôle)
        return HomeScreen(key: ValueKey(utilisateur.uid));
      },
    );
  }
}
