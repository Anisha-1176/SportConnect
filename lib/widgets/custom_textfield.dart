import 'package:sportconnect1/utils/theme.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final TextInputType keyboardType;
  final int? maxLength;
  final Widget? suffixIcon;

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.suffixIcon,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        obscureText: isPassword,
        keyboardType: keyboardType,
        maxLength: maxLength,
        style: TextStyle(color: AppTheme.textColor, fontSize: 16),
        decoration: InputDecoration(
          hintText: hintText,
          counterText: "", // Hide character counter for max length
          prefixIcon: Icon(prefixIcon, color: AppTheme.secondaryTextColor),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
