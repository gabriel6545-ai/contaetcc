import 'package:flutter/material.dart';

import 'routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Contaê',

      theme: ThemeData(
        fontFamily: 'Helvetica',

        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontWeight: FontWeight.normal,
          ),

          bodyMedium: TextStyle(
            fontWeight: FontWeight.normal,
          ),

          bodySmall: TextStyle(
            fontWeight: FontWeight.normal,
          ),

          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
          ),

          headlineLarge: TextStyle(
            fontWeight: FontWeight.bold,
          ),

          headlineMedium: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}