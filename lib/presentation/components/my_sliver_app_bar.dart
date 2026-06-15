import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';

class MySliverAppBar extends StatelessWidget {
  final Widget child;
  final Widget title;

  const MySliverAppBar({
    super.key,
    required this.child,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SliverAppBar(
      foregroundColor: colorScheme.inversePrimary,
      backgroundColor: colorScheme.tertiary,
      expandedHeight: 340,
      collapsedHeight: 120,
      floating: false,
      pinned: true,
      title: Text(
        "FoodieGo",
        style: GoogleFonts.montserrat(fontSize: 20, fontWeight: FontWeight.w700),
      ),
      flexibleSpace: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: FlexibleSpaceBar(
          background: Padding(
            padding: const EdgeInsets.only(bottom: 50.0),
            child: child,
          ),
          title: title,
          centerTitle: true,
          titlePadding: EdgeInsets.zero,
          expandedTitleScale: 1,
        ),
      ),
      actions: [
        Consumer<CartProvider>(
          builder: (context, cart, _) => Stack(
            children: [
              IconButton(
                onPressed: () => context.push('/cart'),
                icon: const Icon(Icons.shopping_cart_checkout_rounded),
              ),
              if (cart.getTotalItemCount() > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${cart.getTotalItemCount()}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
