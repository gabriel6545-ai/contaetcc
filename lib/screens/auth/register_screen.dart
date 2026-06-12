import 'package:contaetcc/core/theme/pallet.dart';
import 'package:flutter/material.dart';

import '../../routes/app_routes.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController cpfController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    cpfController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void register() {
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        emailController.text.isEmpty ||
        cpfController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha todos os campos'),
        ),
      );

      return;
    }

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.home,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),

                const Text(
                  'Cadastre-se',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 40),

                CustomTextField(
                  hint: 'Nome',
                  controller: nameController,
                ),

                CustomTextField(
                  hint: 'Telefone',
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                ),

                CustomTextField(
                  hint: 'E-mail',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                ),

                CustomTextField(
                  hint: 'CPF',
                  controller: cpfController,
                  keyboardType: TextInputType.number,
                ),

                CustomTextField(
                  hint: 'Senha',
                  controller: passwordController,
                  obscureText: true,
                  showPasswordToggle: true,
                ),

                CustomTextField(
                  hint: 'Senha',
                  controller: passwordController,
                  obscureText: true,
                  showPasswordToggle: true,
                ),

                const SizedBox(height: 20),

                CustomButton(
                  text: 'Crie sua conta',
                  onPressed: register,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}