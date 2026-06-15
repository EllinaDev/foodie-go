import 'package:flutter/material.dart';
import 'package:food_delivery_app/domain/models/food.dart';
import 'package:google_fonts/google_fonts.dart';

class MyFoodTile extends StatelessWidget {
  final Food food;
  final void Function()? onTap;

  const MyFoodTile({super.key, required this.food, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                // Text food details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        food.name,
                        style: GoogleFonts.montserrat(
                          color: colorScheme.inversePrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "₺${food.price.toStringAsFixed(0)}",
                        style: GoogleFonts.montserrat(
                          color: colorScheme.inversePrimary.withOpacity(0.75),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        food.description,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: colorScheme.inversePrimary.withOpacity(0.6),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // Food image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    food.imagePath,
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 100,
                      width: 100,
                      color: colorScheme.tertiary,
                      child: Icon(Icons.fastfood_rounded,
                          color: colorScheme.inversePrimary),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(
          indent: 12,
          endIndent: 12,
          color: colorScheme.inversePrimary.withOpacity(0.1),
        ),
      ],
    );
  }
}
