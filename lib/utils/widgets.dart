import 'package:flutter/material.dart';

import '../constants.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController textEditingController;
  final String labelText;
  final Icon? icon;
  final String? hint;
  final bool obscure;

  const CustomTextField({
    super.key,
    required this.textEditingController,
    required this.labelText,
    this.icon,
    this.hint,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: primaryColor,
      controller: textEditingController,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hint,
        prefixIcon: icon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryColor, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        focusColor: primaryColor,
        filled: true,
        fillColor: secondaryColor,
      ),
    );
  }
}
