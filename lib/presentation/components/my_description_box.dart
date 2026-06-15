import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyDescriptionBox extends StatelessWidget {
  const MyDescriptionBox({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.secondary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                "₺30",
                style: GoogleFonts.montserrat(
                  color: colorScheme.inversePrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Delivery fee",
                style: GoogleFonts.montserrat(color: colorScheme.primary),
              ),
            ],
          ),
          Column(
            children: [
              Text(
                "15-30 mins",
                style: GoogleFonts.montserrat(
                  color: colorScheme.inversePrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Delivery time (approx.)",
                style: GoogleFonts.montserrat(color: colorScheme.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
