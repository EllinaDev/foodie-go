import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';
import 'package:food_delivery_app/presentation/components/my_button.dart';
import 'package:food_delivery_app/presentation/components/my_cart_tile.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        final userCart = cart.cart;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              "Cart",
              style: GoogleFonts.montserrat(),
            ),
            backgroundColor: colorScheme.tertiary,
            foregroundColor: colorScheme.inversePrimary,
            actions: [
              if (userCart.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.delete_rounded),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(
                          "Clear the cart?",
                          style: GoogleFonts.montserrat(
                            color: colorScheme.inversePrimary,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text("Cancel", style: GoogleFonts.poppins()),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              final auth = context.read<AuthProvider>();
                              if (auth.currentUser != null) {
                                cart.clearCart(auth.currentUser!.id);
                              }
                            },
                            child: Text("Yes", style: GoogleFonts.poppins()),
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: userCart.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              size: 64,
                              color: colorScheme.inversePrimary.withOpacity(0.3),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "Nothing here :(",
                              style: GoogleFonts.montserrat(
                                color:
                                    colorScheme.inversePrimary.withOpacity(0.5),
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Go pick some foods",
                              style: GoogleFonts.montserrat(
                                color:
                                    colorScheme.inversePrimary.withOpacity(0.35),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: userCart.length,
                        itemBuilder: (context, index) {
                          final cartItem = userCart[index];
                          return MyCartTile(cartItem: cartItem);
                        },
                      ),
              ),

              // Total + checkout
              if (userCart.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total:",
                        style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            color: colorScheme.inversePrimary),
                      ),
                      Text(
                        "₺${cart.getTotalPrice().toStringAsFixed(0)}",
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: colorScheme.inversePrimary,
                        ),
                      ),
                    ],
                  ),
                ),

              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                child: MyButton(
                  onTap: userCart.isEmpty
                      ? null
                      : () => context.push('/payment'),
                  buttonText: "Checkout",
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
