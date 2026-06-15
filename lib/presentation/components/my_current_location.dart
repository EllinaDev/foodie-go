import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';

class MyCurrentLocation extends StatelessWidget {
  const MyCurrentLocation({super.key});

  void openLocationSearchBox(BuildContext context) {
    final textController = TextEditingController();
    final cart = context.read<CartProvider>();
    textController.text = cart.deliveryAddress;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          "Your delivery location",
          style: GoogleFonts.montserrat(
              color: Theme.of(context).colorScheme.inversePrimary),
        ),
        content: TextField(
          controller: textController,
          decoration: InputDecoration(
            hintText: "Enter address...",
            hintStyle: TextStyle(
              color: Theme.of(context)
                  .colorScheme
                  .inversePrimary
                  .withOpacity(0.4),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
          ),
          style: GoogleFonts.poppins(
              color: Theme.of(context).colorScheme.inversePrimary),
        ),
        actions: [
          MaterialButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: GoogleFonts.montserrat(
                  color: Theme.of(context).colorScheme.inversePrimary),
            ),
          ),
          MaterialButton(
            onPressed: () {
              final newAddress = textController.text.trim();
              cart.updateDeliveryAddress(newAddress);
              final auth = context.read<AuthProvider>();
              if (auth.currentUser != null) {
                auth.updateAddress(newAddress);
              }
              Navigator.pop(context);
            },
            child: Text(
              "Save",
              style: GoogleFonts.montserrat(
                color: Theme.of(context).colorScheme.inversePrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Deliver Now",
            style: GoogleFonts.poppins(
              color: colorScheme.inversePrimary.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 4),
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              if (cart.deliveryAddress.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: ElevatedButton.icon(
                    onPressed: () => openLocationSearchBox(context),
                    icon: Icon(
                      Icons.add_location_alt_rounded,
                      color: colorScheme.surface,
                    ),
                    label: Text(
                      "Set Delivery Address",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.surface,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.inversePrimary,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                );
              }

              return GestureDetector(
                onTap: () => openLocationSearchBox(context),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        cart.deliveryAddress,
                        style: GoogleFonts.poppins(
                          color: colorScheme.inversePrimary,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: colorScheme.inversePrimary,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
