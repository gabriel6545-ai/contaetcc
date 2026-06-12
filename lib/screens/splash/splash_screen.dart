import 'dart:math';

import 'package:flutter/material.dart';
import '../../core/theme/pallet.dart';
import '../../routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacementNamed(
          context,
          AppRoutes.home,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset(
              'assets/images/logo-aplicativo-fundo-transparente-preto.png',
              width: 220,
            ),

            const SizedBox(height: 40),

            const GradientLoader(),
          ],
        ),
      ),
    );
  }
}

class GradientLoader extends StatefulWidget {
  const GradientLoader({super.key});

  @override
  State<GradientLoader> createState() => _GradientLoaderState();
}

class _GradientLoaderState extends State<GradientLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return Transform.rotate(
          angle: controller.value * 2 * pi,

          child: Container(
            width: 45,
            height: 45,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              gradient: SweepGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primary.withOpacity(0.6),
                  AppColors.primary.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),

            child: Container(
              margin: const EdgeInsets.all(6),

              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }
}