import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/models/cart_item.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';
import 'package:food_delivery_app/presentation/components/my_quantity_selector.dart';

class MyCartTile extends StatelessWidget {
  final CartItem cartItem;

  const MyCartTile({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  // Food image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      cartItem.food.imagePath,
                      height: 80,
                      width: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 80,
                        width: 80,
                        color: Theme.of(context).colorScheme.tertiary,
                        child: Icon(Icons.fastfood_rounded,
                            color: Theme.of(context).colorScheme.inversePrimary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Name and price
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cartItem.food.name,
                          overflow: TextOverflow.clip,
                          style: GoogleFonts.poppins(
                            color: Theme.of(context).colorScheme.inversePrimary,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "₺${cartItem.food.price.toStringAsFixed(0)}",
                          style: GoogleFonts.poppins(
                            color: Theme.of(context).colorScheme.inversePrimary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Quantity selector
                  MyQuantitySelector(
                    food: cartItem.food,
                    quantity: cartItem.quantity,
                    onDecrement: () {
                      final auth = context.read<AuthProvider>();
                      if (auth.currentUser != null) {
                        cart.removeFromCart(auth.currentUser!.id, cartItem);
                      }
                    },
                    onIncrement: () {
                      final auth = context.read<AuthProvider>();
                      if (auth.currentUser != null) {
                        cart.addToCart(
                            auth.currentUser!.id, cartItem.food, cartItem.selectedAddon);
                      }
                    },
                  ),
                ],
              ),
            ),

            // Addon chips
            if (cartItem.selectedAddon.isNotEmpty)
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 8, bottom: 8, right: 8),
                  children: cartItem.selectedAddon
                      .map((addon) => Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: FilterChip(
                              label: Text(
                                "${addon.name} (+₺${addon.price.toStringAsFixed(0)})",
                              ),
                              onSelected: (_) {},
                              backgroundColor:
                                  Theme.of(context).colorScheme.tertiary,
                              shape: StadiumBorder(
                                side: BorderSide(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .inversePrimary
                                      .withOpacity(0.3),
                                ),
                              ),
                              labelStyle: GoogleFonts.poppins(
                                color: Theme.of(context)
                                    .colorScheme
                                    .inversePrimary,
                                fontSize: 11,
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
