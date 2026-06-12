import 'package:contaetcc/core/theme/pallet.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {

  final String hint;
  final bool obscureText;
  final bool showPasswordToggle;

  final TextEditingController controller;

  final IconData? icon;

  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    required this.hint,
    required this.controller,

    this.obscureText = false,
    this.showPasswordToggle = false,

    this.icon,

    this.keyboardType = TextInputType.text,
  });

  @override
  State<CustomTextField> createState() =>
      _CustomTextFieldState();
}

class _CustomTextFieldState
    extends State<CustomTextField> {

  late bool isHidden;

  @override
  void initState() {
    super.initState();

    isHidden = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.only(bottom: 20),

      child: TextField(
        controller: widget.controller,

        obscureText: isHidden,

        keyboardType: widget.keyboardType,

        decoration: InputDecoration(
          hintText: widget.hint,

          filled: true,
          fillColor: AppColors.inputBackground,

          suffixIcon: widget.showPasswordToggle

              ? IconButton(

                  icon: Icon(
                    isHidden
                        ? Icons.visibility_off
                        : Icons.visibility,

                    color: AppColors.icon,
                  ),

                  onPressed: () {

                    setState(() {

                      isHidden = !isHidden;
                    });
                  },
                )

              : widget.icon != null

                  ? Icon(
                      widget.icon,
                      color: AppColors.icon,
                    )

                  : null,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),

            borderSide: const BorderSide(
              color: AppColors.border,
              width: 2,
            ),
          ),

          contentPadding:
              const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 22,
          ),
        ),

        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}