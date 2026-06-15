import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/models/food.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';
import 'package:food_delivery_app/presentation/components/my_button.dart';

class FoodPage extends StatefulWidget {
  final Food food;

  const FoodPage({super.key, required this.food});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  Map<AddOn, bool> _selectedAddons = {};

  @override
  void initState() {
    super.initState();
    _selectedAddons = {
      for (final addon in widget.food.availableAddOns) addon: false,
    };
  }

  Future<void> _addToCart() async {
    final auth = context.read<AuthProvider>();
    final cart = context.read<CartProvider>();

    if (auth.currentUser == null) {
      context.go('/login');
      return;
    }

    final selected = _selectedAddons.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .toList();

    await cart.addToCart(auth.currentUser!.id, widget.food, selected);

    if (mounted) {
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${widget.food.name} added to cart!"),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Food image
                  Stack(
                    children: [
                      Image.asset(
                        widget.food.imagePath,
                        width: double.infinity,
                        height: 280,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 280,
                          color: colorScheme.tertiary,
                          child: Icon(Icons.fastfood_rounded,
                              size: 80, color: colorScheme.inversePrimary),
                        ),
                      ),
                      Positioned(
                        top: 48,
                        left: 16,
                        child: GestureDetector(
                          onTap: () => context.pop(),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: colorScheme.surface.withOpacity(0.85),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.arrow_back_ios_new_rounded,
                                color: colorScheme.inversePrimary, size: 18),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name & price
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                widget.food.name,
                                style: GoogleFonts.montserrat(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.inversePrimary,
                                ),
                              ),
                            ),
                            Text(
                              "₺${widget.food.price.toStringAsFixed(0)}",
                              style: GoogleFonts.montserrat(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: colorScheme.inversePrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.food.description,
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            color: colorScheme.inversePrimary.withOpacity(0.65),
                          ),
                        ),

                        if (widget.food.availableAddOns.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          Divider(color: colorScheme.tertiary),
                          const SizedBox(height: 8),
                          Text(
                            "Add-ons",
                            style: GoogleFonts.montserrat(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.inversePrimary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ..._selectedAddons.entries.map((entry) {
                            final addon = entry.key;
                            final isSelected = entry.value;
                            return CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                addon.name,
                                style: GoogleFonts.montserrat(
                                  color: colorScheme.inversePrimary,
                                ),
                              ),
                              subtitle: Text(
                                "+ ₺${addon.price.toStringAsFixed(0)}",
                                style: GoogleFonts.montserrat(
                                  color: colorScheme.inversePrimary
                                      .withOpacity(0.5),
                                  fontSize: 12,
                                ),
                              ),
                              value: isSelected,
                              activeColor: colorScheme.inversePrimary,
                              checkColor: colorScheme.surface,
                              onChanged: (val) {
                                setState(() {
                                  _selectedAddons[addon] = val ?? false;
                                });
                              },
                            );
                          }),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Add to cart button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: MyButton(
              buttonText: "Add to Cart",
              onTap: _addToCart,
            ),
          ),
        ],
      ),
    );
  }
}
