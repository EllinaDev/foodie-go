import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isObscured;

  const MyTextfield({
    super.key,
    required this.controller,
    required this.hintText,
    required this.isObscured,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextField(
      controller: controller,
      obscureText: isObscured,
      style: GoogleFonts.poppins(color: colorScheme.inversePrimary),
      decoration: InputDecoration(
        filled: true,
        fillColor: colorScheme.tertiary,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.inversePrimary.withOpacity(0.15)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.inversePrimary),
        ),
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(
          color: colorScheme.inversePrimary.withOpacity(0.4),
        ),
      ),
    );
  }
}
