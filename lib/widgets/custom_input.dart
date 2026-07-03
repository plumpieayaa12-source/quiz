import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  final String label;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? initialValue;
  final int maxLines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final IconData? prefixIcon;

  const CustomInput({
    super.key,
    required this.label,
    this.hintText,
    this.keyboardType,
    this.obscureText = false,
    this.initialValue,
    this.maxLines = 1,
    this.controller,
    this.validator,
    this.onSaved,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      initialValue: initialValue,
      maxLines: maxLines,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      onSaved: onSaved,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
      ),
    );
  }
}
