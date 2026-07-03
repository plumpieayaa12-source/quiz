import 'package:flutter/material.dart';
import 'package:medic_reminder/screens/splash_screen.dart';
import 'package:medic_reminder/screens/onboarding_screen.dart';
import 'package:medic_reminder/screens/auth/login_screen.dart';
import 'package:medic_reminder/screens/auth/register_screen.dart';
import 'package:medic_reminder/screens/home/home_screen.dart';
import 'package:medic_reminder/screens/medicine/medicine_from_screen.dart';
import 'package:medic_reminder/screens/medicine/medicine_detail_screen.dart';
import 'package:medic_reminder/screens/medicine/used_medicines_screen.dart';
import 'package:medic_reminder/screens/history/history_screen.dart';
import 'package:medic_reminder/screens/profile/profile_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String addMedicine = '/medicine/add';
  static const String editMedicine = '/medicine/edit';
  static const String detailMedicine = '/medicine/detail';
  static const String usedMedicines = '/medicine/used';
  static const String history = '/history';
  static const String profile = '/profile';
}

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _buildRoute(const SplashScreen());
      case AppRoutes.onboarding:
        return _buildRoute(const OnboardingScreen());
      case AppRoutes.login:
        return _buildRoute(const LoginScreen());
      case AppRoutes.register:
        return _buildRoute(const RegisterScreen());
      case AppRoutes.home:
        return _buildRoute(const HomeScreen());
      case AppRoutes.addMedicine:
        return _buildRoute(const MedicineFormScreen(isEdit: false));
      case AppRoutes.editMedicine:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(MedicineFormScreen(isEdit: true, medicineId: args['id']));
      case AppRoutes.detailMedicine:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(MedicineDetailScreen(medicineId: args['id']));
      case AppRoutes.usedMedicines:
        return _buildRoute(const UsedMedicinesScreen());
      case AppRoutes.history:
        return _buildRoute(const HistoryScreen());
      case AppRoutes.profile:
        return _buildRoute(const ProfileScreen());
      default:
        return _buildRoute(const Scaffold(
          body: Center(child: Text('Route not found')),
        ));
    }
  }

  static PageRouteBuilder _buildRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        const begin = Offset(0.0, 0.1);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return FadeTransition(opacity: animation, child: SlideTransition(position: animation.drive(tween), child: child));
      },
    );
  }
}
