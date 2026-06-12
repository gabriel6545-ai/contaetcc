import 'package:flutter/material.dart';

import '../../core/theme/pallet.dart';
import '../../widgets/app_header.dart';
import '../../widgets/custom_bottom_nav.dart';

class ChartsScreen extends StatelessWidget {
  const ChartsScreen({super.key});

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
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [
                      SizedBox(height: width * 0.06),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,

                        children: [
                          Text(
                            'Gráficos',

                            style: TextStyle(
                              fontSize:
                                  width * 0.11,
                              fontWeight:
                                  FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),

                          Icon(
                            Icons.show_chart,
                            color:
                                AppColors.primary,
                            size: width * 0.11,
                          ),
                        ],
                      ),

                      SizedBox(height: width * 0.10),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: [
                          Container(
                            width: 14,
                            height: 14,

                            decoration:
                                BoxDecoration(
                              color: AppColors
                                  .primary,

                              shape:
                                  BoxShape.circle,
                            ),
                          ),

                          const SizedBox(
                              width: 8),

                          Text(
                            'Renda',

                            style: TextStyle(
                              fontSize:
                                  width * 0.045,
                            ),
                          ),

                          const SizedBox(
                              width: 30),

                          Container(
                            width: 14,
                            height: 14,

                            decoration:
                                const BoxDecoration(
                              color: Colors.black,
                              shape:
                                  BoxShape.circle,
                            ),
                          ),

                          const SizedBox(
                              width: 8),

                          Text(
                            'Gastos',

                            style: TextStyle(
                              fontSize:
                                  width * 0.045,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: width * 0.08),

                      SizedBox(
                        height: width * 0.65,

                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceEvenly,

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .end,

                          children: [
                            chartColumn(
                              width,
                              'Jan',
                              220,
                              180,
                            ),

                            chartColumn(
                              width,
                              'Fev',
                              220,
                              190,
                            ),

                            chartColumn(
                              width,
                              'Mar',
                              220,
                              185,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: width * 0.12),

                      Text(
                        'Parcial dos meses',

                        style: TextStyle(
                          fontSize:
                              width * 0.10,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: width * 0.04),

                      infoText(
                        width,
                        'Renda média: R\$ 1518,00',
                      ),

                      infoText(
                        width,
                        'Gasto médio: R\$ 1310,00',
                      ),

                      infoText(
                        width,
                        'Economia média: R\$ 208,00',
                      ),

                      infoText(
                        width,
                        'Mês que mais gastou: Fevereiro',
                      ),

                      SizedBox(height: width * 0.12),

                      GestureDetector(
                        onTap: () { 

                          showModalBottomSheet(
                            context: context,

                            isScrollControlled:
                                true,

                            backgroundColor:
                                Colors.white,

                            shape:
                                const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.vertical(
                                top: Radius.circular(
                                  30,
                                ),
                              ),
                            ),

                            builder: (context) {

                              return Padding(
                                padding:
                                    EdgeInsets.only(
                                  left: 24,
                                  right: 24,
                                  top: 24,

                                  bottom:
                                      MediaQuery.of(
                                    context,
                                  ).viewInsets.bottom +
                                          24,
                                ),

                                child: Column(
                                  mainAxisSize:
                                      MainAxisSize.min,

                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [

                                    const Text(
                                      'Criar Novo Gráfico',

                                      style:
                                          TextStyle(
                                        fontSize: 30,
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),

                                    const SizedBox(
                                      height: 25,
                                    ),

                                    DropdownButtonFormField<String>(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppColors.inputBackground,

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(18),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),

                                  hint: const Text('Período'),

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
                                    fillColor: AppColors.inputBackground,

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(18),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),

                                  hint: const Text('Tipo de gráfico'),

                                  items: const [
                                    DropdownMenuItem(
                                      value: 'Barras',
                                      child: Text('Barras'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Pizza',
                                      child: Text('Pizza'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Linha',
                                      child: Text('Linha'),
                                    ),

                                    DropdownMenuItem(
                                      value: 'Área',
                                      child: Text('Área'),
                                    ),
                                  ],

                                  onChanged: (value) {},
                                ),

                                    const SizedBox(
                                      height: 30,
                                    ),

                                    SizedBox(
                                      width:
                                          double.infinity,
                                      height: 60,

                                      child:
                                          ElevatedButton(
                                        style:
                                            ElevatedButton.styleFrom(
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
                                              content:
                                                  Text(
                                                'Gráfico criado!',
                                              ),
                                            ),
                                          );
                                        },

                                        child:
                                            const Text(
                                          'Gerar gráfico',

                                          style:
                                              TextStyle(
                                            fontSize:
                                                22,

                                            color: Colors
                                                .white,

                                            fontWeight:
                                                FontWeight
                                                    .bold,
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(
                                      height: 10,
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },

                        child: Container(
                          width: double.infinity,

                          padding:
                              EdgeInsets.symmetric(
                            horizontal:
                                width * 0.05,

                            vertical:
                                width * 0.05,
                          ),

                          decoration: BoxDecoration(
                            color: AppColors
                                .inputBackground,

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
                                'Crie novos Gráficos',

                                style: TextStyle(
                                  fontSize:
                                      width * 0.06,

                                  fontWeight:
                                      FontWeight
                                          .bold,

                                  color:
                                      Colors.grey[700],
                                ),
                              ),

                              Icon(
                                Icons
                                    .add_circle_outline,

                                size:
                                    width * 0.10,

                                color:
                                    Colors.grey[700],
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
            ),
          ],
        ),
      ),

        bottomNavigationBar: const CustomBottomNav(
          currentIndex: 1,
          
      ),
    );
  }

  Widget chartColumn(
    double width,
    String month,
    double rendaHeight,
    double gastoHeight,
  ) {

    return Column(
      mainAxisAlignment:
          MainAxisAlignment.end,

      children: [
        Row(
          crossAxisAlignment:
              CrossAxisAlignment.end,

          children: [
            Container(
              width: width * 0.11,
              height: rendaHeight,

              decoration: BoxDecoration(
                color: AppColors.primary,

                borderRadius:
                    BorderRadius.circular(14),
              ),
            ),

            SizedBox(width: width * 0.02),

            Container(
              width: width * 0.11,
              height: gastoHeight,

              decoration: BoxDecoration(
                color: Colors.black,

                borderRadius:
                    BorderRadius.circular(14),
              ),
            ),
          ],
        ),

        SizedBox(height: width * 0.03),

        Text(
          month,

          style: TextStyle(
            fontSize: width * 0.05,
          ),
        ),
      ],
    );
  }

  Widget infoText(
    double width,
    String text,
  ) {

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 10,
      ),

      child: Text(
        text,

        style: TextStyle(
          fontSize: width * 0.055,
          color: Colors.black,
        ),
      ),
    );
  }
}