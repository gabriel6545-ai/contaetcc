import 'package:flutter/material.dart';

import '../../core/theme/pallet.dart';
import '../../widgets/app_header.dart';
import '../../widgets/custom_bottom_nav.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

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
                padding: const EdgeInsets.all(24),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const SizedBox(height: 20),

                    const Text(
                      'Relatório',
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Renda',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Salário - R\$ 3.000,00\n\n'
                      'Dividendos - R\$ 100,00\n\n'
                      'Renda Total - R\$ 3.500,00',
                      style: TextStyle(
                        fontSize: 24,
                      ),
                    ),

                    const SizedBox(height: 40),

                    const Text(
                      'Despesas',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Moradia - R\$ 1.200,00\n\n'
                      'Alimentação - R\$ 600,00\n\n'
                      'Transporte - R\$ 300,00',
                      style: TextStyle(
                        fontSize: 24,
                      ),
                    ),

                    SizedBox(height: width * 0.12),

                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.white,

                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(30),
                            ),
                          ),

                          builder: (context) {
                            return Padding(
                              padding: EdgeInsets.only(
                                left: 24,
                                right: 24,
                                top: 24,
                                bottom:
                                    MediaQuery.of(context)
                                            .viewInsets
                                            .bottom +
                                        24,
                              ),

                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [
                                  const Text(
                                    'Criar Novo Relatório',
                                    style: TextStyle(
                                      fontSize: 30,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 25),

                                  DropdownButtonFormField<String>(
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor:
                                          AppColors.inputBackground,

                                      border:
                                          OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(
                                          18,
                                        ),
                                        borderSide:
                                            BorderSide.none,
                                      ),
                                    ),

                                    hint: const Text(
                                      'Período',
                                    ),

                                    items: const [
                                    DropdownMenuItem(
                                      value: 'Janeiro',
                                      child: Text('Janeiro'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Fevereiro',
                                      child: Text('Fevereiro'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Março',
                                      child: Text('Março'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Abril',
                                      child: Text('Abril'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Maio',
                                      child: Text('Maio'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Junho',
                                      child: Text('Junho'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Julho',
                                      child: Text('Julho'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Agosto',
                                      child: Text('Agosto'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Setembro',
                                      child: Text('Setembro'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Outubro',
                                      child: Text('Outubro'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Novembro',
                                      child: Text('Novembro'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Dezembro',
                                      child: Text('Dezembro'),
                                    ),
                                  ],

                                  onChanged: (value) {},
                                ),

                                const SizedBox(height: 20),

                                DropdownButtonFormField<String>(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppColors.inputBackground,

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(18),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),

                                  hint: const Text('Categoria'),

                                  items: const [
                                    DropdownMenuItem(
                                      value: 'Todos',
                                      child: Text('Todos'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Alimentação',
                                      child: Text('Alimentação'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Transporte',
                                      child: Text('Transporte'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Lazer',
                                      child: Text('Lazer'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Educação',
                                      child: Text('Educação'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Saúde',
                                      child: Text('Saúde'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Outros',
                                      child: Text('Outros'),
                                    ),
                                  ],

                                    onChanged: (value) {},
                                  ),

                                  const SizedBox(height: 20),

                                  DropdownButtonFormField<String>(
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor:
                                          AppColors.inputBackground,

                                      border:
                                          OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(
                                          18,
                                        ),
                                        borderSide:
                                            BorderSide.none,
                                      ),
                                    ),

                                    hint: const Text(
                                      'Tipo de relatório',
                                    ),

                                    items: const [
                                      DropdownMenuItem(
                                        value:
                                            'Resumo Geral',
                                        child: Text(
                                          'Resumo Geral',
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Receitas',
                                        child: Text(
                                          'Receitas',
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Despesas',
                                        child: Text(
                                          'Despesas',
                                        ),
                                      ),
                                    ],

                                    onChanged: (value) {},
                                  ),

                                  const SizedBox(height: 30),

                                  SizedBox(
                                    width: double.infinity,
                                    height: 60,

                                    child: ElevatedButton(
                                      style:
                                          ElevatedButton
                                              .styleFrom(
                                        backgroundColor:
                                            AppColors
                                                .primary,

                                        shape:
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(
                                            18,
                                          ),
                                        ),
                                      ),

                                      onPressed: () {
                                        Navigator.pop(
                                          context,
                                        );

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Relatório criado!',
                                            ),
                                          ),
                                        );
                                      },

                                      child: const Text(
                                        'Gerar relatório',
                                        style: TextStyle(
                                          fontSize: 22,
                                          color:
                                              Colors.white,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 10),
                                ],
                              ),
                            );
                          },
                        );
                      },

                      child: Container(
                        width: double.infinity,

                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05,
                          vertical: width * 0.05,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.inputBackground,

                          borderRadius:
                              BorderRadius.circular(
                            24,
                          ),
                        ),

                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,

                          children: [
                            Text(
                              'Criar Novo Relatório',
                              style: TextStyle(
                                fontSize:
                                    width * 0.06,
                                fontWeight:
                                    FontWeight.bold,
                                color:
                                    Colors.grey[700],
                              ),
                            ),

                            Icon(
                              Icons.add_circle_outline,
                              size: width * 0.10,
                              color: Colors.grey[700],
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: width * 0.04),

                    Container(
                      width: double.infinity,

                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.05,
                        vertical: width * 0.05,
                      ),

                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(24),
                      ),

                      child: InkWell(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'PDF exportado com sucesso!',
                              ),
                            ),
                          );
                        },

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: const [
                            Text(
                              'Exportar PDF',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            Icon(
                              Icons.picture_as_pdf,
                              size: 40,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: width * 0.08),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: const CustomBottomNav(
        currentIndex: 2,
      ),
    );
  }
}