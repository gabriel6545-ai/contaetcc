import 'package:flutter/material.dart';

import '../core/theme/pallet.dart';
import '../routes/app_routes.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      height: width * 0.20,
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          navItem(
            context,
            icon: Icons.home_rounded,
            label: 'Início',
            route: AppRoutes.home,
            index: 0,
          ),

          navItem(
            context,
            icon: Icons.show_chart,
            label: 'Gráficos',
            route: AppRoutes.charts,
            index: 1,
          ),

          navItem(
            context,
            icon: Icons.description_outlined,
            label: 'Relatórios',
            route: AppRoutes.reports,
            index: 2,
          ),

          navItem(
            context,
            icon: Icons.add_circle_outline,
            label: 'Gastos',
            route: AppRoutes.expenses,
            index: 3,
          ),
        ],
      ),
    );
  }

  Widget navItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
    required int index,
  }) {
    final bool selected = currentIndex == index;

    return InkWell(
      onTap: () {
        Navigator.pushReplacementNamed(
          context,
          route,
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 28,
            color: selected
                ? AppColors.primary
                : Colors.grey,
          ),

          const SizedBox(height: 4),

          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selected
                  ? AppColors.primary
                  : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}