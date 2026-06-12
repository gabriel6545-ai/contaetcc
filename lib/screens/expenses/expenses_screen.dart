import 'package:flutter/material.dart';

import '../../core/theme/pallet.dart';
import '../../widgets/app_header.dart';
import '../../widgets/custom_bottom_nav.dart';
import 'package:flutter/services.dart';


class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final TextEditingController priceController =
      TextEditingController();

  final TextEditingController categoryController =
      TextEditingController();

  final TextEditingController dateController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  Future<void> selectDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        dateController.text =
            '${pickedDate.day.toString().padLeft(2, '0')}/'
            '${pickedDate.month.toString().padLeft(2, '0')}/'
            '${pickedDate.year}';
      });
    }
  }

  void registerExpense() {
    if (priceController.text.isEmpty ||
        categoryController.text.isEmpty ||
        dateController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Preencha todos os campos obrigatórios!',
          ),
        ),
      );

      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Gasto cadastrado com sucesso!',
        ),
      ),
    );

    priceController.clear();
    categoryController.clear();
    dateController.clear();
    descriptionController.clear();
  }

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),

      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 4,
      ),

      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(20),
      ),

      child: TextField(
        controller: controller,
        maxLines: maxLines,

        style: const TextStyle(
          fontSize: 22,
        ),

        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,

          hintStyle: const TextStyle(
            fontSize: 22,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    const SizedBox(height: 20),

                    const Text(
                      'Cadastrar Gastos',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 30),

                    buildField(
                      controller: priceController,
                      hint: 'Preço*',
                    ),

                    Container(
                      margin:
                          const EdgeInsets.only(bottom: 20),

                      child:
                          DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor:
                              AppColors.inputBackground,

                          contentPadding:
                              const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 22,
                          ),

                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),

                        hint: const Text(
                          'Categoria*',
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.grey,
                          ),
                        ),

                        items: const [
                          DropdownMenuItem(
                            value: 'Alimentação',
                            child:
                                Text('Alimentação'),
                          ),
                          DropdownMenuItem(
                            value: 'Transporte',
                            child:
                                Text('Transporte'),
                          ),
                          DropdownMenuItem(
                            value: 'Moradia',
                            child: Text('Moradia'),
                          ),
                          DropdownMenuItem(
                            value: 'Saúde',
                            child: Text('Saúde'),
                          ),
                          DropdownMenuItem(
                            value: 'Educação',
                            child:
                                Text('Educação'),
                          ),
                          DropdownMenuItem(
                            value: 'Lazer',
                            child: Text('Lazer'),
                          ),
                          DropdownMenuItem(
                            value: 'Compras',
                            child: Text('Compras'),
                          ),
                          DropdownMenuItem(
                            value: 'Outros',
                            child: Text('Outros'),
                          ),
                        ],

                        onChanged: (value) {
                          categoryController.text =
                              value ?? '';
                        },
                      ),
                    ),

                    GestureDetector(
                      onTap: selectDate,

                      child: AbsorbPointer(
                        child: buildField(
                          controller: dateController,
                          hint: 'Data*',
                        ),
                      ),
                    ),

                    buildField(
                      controller:
                          descriptionController,
                      hint: 'Descrição',
                      maxLines: 3,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: registerExpense,

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.endFloat,

      bottomNavigationBar:
          const CustomBottomNav(
        currentIndex: 3,
      ),
    );
  }
}