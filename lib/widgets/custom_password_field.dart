import 'package:flutter/material.dart';

import '../core/theme/pallet.dart';

class CustomPasswordField extends StatefulWidget {

  final TextEditingController controller;
  final String hint;

  const CustomPasswordField({
    super.key,
    required this.controller,
    required this.hint,
  });

  @override
  State<CustomPasswordField> createState() =>
      _CustomPasswordFieldState();
}

class _CustomPasswordFieldState
    extends State<CustomPasswordField> {

  bool isHidden = true;

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.only(bottom: 20),

      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),

      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(20),
      ),

      child: TextField(
        controller: widget.controller,

        obscureText: isHidden,

        decoration: InputDecoration(
          border: InputBorder.none,

          hintText: widget.hint,

          suffixIcon: IconButton(

            icon: Icon(
              isHidden
                  ? Icons.visibility_off
                  : Icons.visibility,
            ),

            onPressed: () {

              setState(() {

                isHidden = !isHidden;
              });
            },
          ),
        ),
      ),
    );
  }
}