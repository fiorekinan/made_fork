import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:madefork_app/auth/login_screen.dart';
import 'package:madefork_app/auth/register_screen.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _showLogin = true;

  void _toggleView() {
    setState(() => _showLogin = !_showLogin);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        // Kalau masih loading, jangan kemana-mana
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // JIKA USER ADA → JANGAN MASUK HOME → 
        // BIARKAN ROUTE UTAMA YANG ARAHKAN KE MAIN
        if (snapshot.hasData) {
          return const SizedBox(); 
        }

        // JIKA USER TIDAK ADA → tampilkan login/register
        return _showLogin
            ? LoginScreen(onRegisterTap: _toggleView)
            : RegisterScreen(onLoginTap: _toggleView);
      },
    );
  }
}
