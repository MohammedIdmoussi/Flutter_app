import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';
import 'login_screen.dart';
import 'user/user_page.dart';
import 'admin/admin_page.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        // Show loading indicator while checking auth state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // If user is signed in, check if admin or regular user
        if (snapshot.hasData) {
          return FutureBuilder<UserModel?>(
            future: authService.getUserData(snapshot.data!.uid),
            builder: (context, userSnapshot) {
              if (userSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (!userSnapshot.hasData) {
                return const Scaffold(
                  body: Center(
                    child: Text('Error loading user data'),
                  ),
                );
              }

              final userData = userSnapshot.data!;

              // Route based on isAdmin status
              if (userData.isAdmin) {
                return const AdminPage();
              } else {
                return const UserPage();
              }
            },
          );
        }

        // If user is not signed in, show login screen
        return const LoginScreen();
      },
    );
  }
}