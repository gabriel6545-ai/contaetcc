import 'package:flutter/material.dart';

import '../routes/app_routes.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      height: width * 0.18,
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      color: Colors.black,

      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.home,
                );
              },

              child: Image.asset(
                'assets/images/logo-aplicativo-fundo-preto.png',
                height: width * 0.30,
                fit: BoxFit.contain,
              ),
            ),

            InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.login,
                );
              },

              borderRadius: BorderRadius.circular(100),

              child: CircleAvatar(
                radius: width * 0.05,
                backgroundColor: Colors.grey[400],

                child: Icon(
                  Icons.person,
                  color: Colors.white,
                  size: width * 0.07,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}