import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({
    super.key,
    this.hinttext,
    this.inputType,
    required this.onChanged,
    this.obscureText = false,
  });
  String? hinttext;
  bool? obscureText;
  TextInputType? inputType;
  Function(String?) onChanged;
  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText!,
      keyboardType: inputType,

      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hinttext,

        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(),
          borderRadius: BorderRadius.circular(10),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
