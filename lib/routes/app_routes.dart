import 'package:flutter/material.dart';

import '../screens/home/home_screen.dart';
import '../screens/charts/charts_screen.dart';
import '../screens/reports/reports_screen.dart';
import '../screens/expenses/expenses_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/splash/splash_screen.dart';

class AppRoutes {

  static const String splash = '/';

  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String charts = '/charts';
  static const String reports = '/reports';
  static const String plans = '/plans';
  static const String expenses = '/expenses';
  static const String faq = '/faq';

  static Map<String, WidgetBuilder> routes = {

    splash: (context) => const SplashScreen(),

    home: (context) => const HomeScreen(),

    login: (context) => const LoginScreen(),

    register: (context) => const RegisterScreen(),

    charts: (context) => const ChartsScreen(),

    reports: (context) => const ReportsScreen(),

    expenses: (context) => const ExpensesScreen(),

  };
}