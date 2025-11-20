import 'package:flutter/material.dart';

// Tema global
import 'common/theme.dart';

// Common
import 'common/loading_screen.dart';

// Auth
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/forgot_password.dart';

// Cliente
import 'screens/client/client_home.dart';

// Admin
import 'screens/admin/admin_home.dart';

class DeliciaApp extends StatelessWidget {
  const DeliciaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Delicia Pastelería",
      debugShowCheckedModeBanner: false,
      theme: DeliciaTheme.theme,
      home: const LoadingScreen(),
      routes: {
        "/login": (_) => const LoginScreen(),
        "/register": (_) => const RegisterScreen(),
        "/forgot_password": (_) => const ForgotPasswordScreen(),
        "/client_home": (_) => const ClientHomeScreen(),
        "/admin_home": (_) => const AdminHomeScreen(),
      },
    );
  }
}
