import 'package:flutter/material.dart';

import 'splash_screen.dart';
import 'onboarding1.dart';
import 'onboarding2.dart';
import 'onboarding3.dart';
import 'onboarding4.dart';
import 'onboarding5.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

void main() {
  runApp(const MetroSafeApp());
}

class MetroSafeApp extends StatelessWidget {
  const MetroSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Metro Safe',

      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),

        '/onboarding1': (context) => const Onboarding1(),

        '/onboarding2': (context) => const Onboarding2(),

        '/onboarding3': (context) => const Onboarding3(),

        '/onboarding4': (context) => const Onboarding4(),

        '/onboarding5': (context) => const Onboarding5(),

        '/login': (context) => const LoginScreen(),

        '/signup': (context) => const SignupScreen(),
      },
    );
  }
}