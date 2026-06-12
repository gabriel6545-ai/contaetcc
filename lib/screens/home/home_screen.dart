import 'package:flutter/material.dart';

import '../../core/theme/pallet.dart';
import '../../widgets/app_header.dart';
import '../../widgets/custom_bottom_nav.dart';
import '../../widgets/pie_chart.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(width * 0.06),

                  child: Column(
                    children: [
                      SizedBox(height: width * 0.08),

                      Text.rich(
                        TextSpan(
                          text: 'Bem-vindo\nao ',
                          style: TextStyle(
                            fontSize: width * 0.10,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                          children: [
                            TextSpan(
                              text: 'Contaê',
                              style: TextStyle(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: width * 0.10),

                      const PieChartWidget(),

                      SizedBox(height: width * 0.05),

                      Text(
                        'Distribuição de Gastos',
                        style: TextStyle(
                          fontSize: width * 0.055,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: width * 0.05),

                      Wrap(
                        spacing: 20,
                        runSpacing: 10,
                        alignment: WrapAlignment.center,
                        children: [
                          legendItem(
                            AppColors.primary,
                            'Contas - 30%',
                          ),

                          legendItem(
                            Colors.black,
                            'Lazer - 25%',
                          ),

                          legendItem(
                            Colors.grey,
                            'Transporte - 20%',
                          ),

                          legendItem(
                            Colors.grey.shade400,
                            'Outros - 15%',
                          ),
                        ],
                      ),

                      SizedBox(height: width * 0.08),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Gastos recentes',
                          style: TextStyle(
                            fontSize: width * 0.08,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),

                      SizedBox(height: width * 0.05),

                      expenseItem(
                        'Mercado',
                        'R\$ 120,00',
                        'Há 1 dia',
                      ),

                      expenseItem(
                        'Uber',
                        'R\$ 35,00',
                        'Há 2 dias',
                      ),

                      expenseItem(
                        'Lanche',
                        'R\$ 28,50',
                        'Há 4 dias',
                      ),

                      expenseItem(
                        'Farmácia',
                        'R\$ 62,00',
                        'Há 1 semana',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: const CustomBottomNav(
        currentIndex: 0,
      ),
    );
  }

  Widget legendItem(
    Color color,
    String text,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,

      children: [
        Container(
          width: 12,
          height: 12,

          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),

        const SizedBox(width: 6),

        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget expenseItem(
      String title,
      String value,
      String daysAgo,
    ) {
      return Container(
        width: double.infinity,

        margin: const EdgeInsets.only(
          bottom: 12,
        ),

        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: AppColors.inputBackground,
          borderRadius: BorderRadius.circular(16),
        ),

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

          children: [
            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  daysAgo,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),

            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
   }
}