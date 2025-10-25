
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import 'customer/customer_home_screen.dart';
import 'driver/driver_home_screen.dart';
import 'auth/authentication_service.dart';
import 'auth/login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseUser = context.watch<User?>();
    final authService = context.read<AuthenticationService>();

    if (firebaseUser != null) {
      return FutureBuilder<String?>(
        future: authService.getUserRole(firebaseUser.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            if (snapshot.data == 'driver') {
              return const DriverHomeScreen();
            } else {
              return const CustomerHomeScreen();
            }
          }
          return const LoginScreen();
        },
      );
    }
    return const LoginScreen();
  }
}
