import 'package:flutter/material.dart';
import 'package:project_lens/features/auth/signup_screen.dart';

import '../features/onboarding/onboarding_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/home/home_screen.dart';
import '../features/ai_result/ai_result_screen.dart';
import '../features/history/history_screen.dart';
import '../features/profile/profile_screen.dart';

class AppRouter {

  static Route<dynamic> generateRoute(RouteSettings settings) {

    switch (settings.name) {

      case "/":
        return MaterialPageRoute(
          builder: (_) => const OnboardingScreen(),
        );

      case "/login":
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case "/signup":
        return MaterialPageRoute(
          builder: (_) => const SignupScreen(),
        );

      case "/home":
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      case "/result":
        return MaterialPageRoute(
          builder: (_) => const AIResultScreen(),
        );

      case "/history":
        return MaterialPageRoute(
          builder: (_) => const HistoryScreen(),
        );

      case "/profile":
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const OnboardingScreen(),
        );

    }

  }

}