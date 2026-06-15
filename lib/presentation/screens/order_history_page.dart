import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/models/order.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/domain/providers/order_provider.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthProvider>();
      if (auth.currentUser != null) {
        context.read<OrderProvider>().loadOrderHistory(auth.currentUser!.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text("Order History", style: GoogleFonts.montserrat()),
        backgroundColor: colorScheme.tertiary,
        foregroundColor: colorScheme.inversePrimary,
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, _) {
          if (orderProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final orders = orderProvider.orders;

          if (orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 64,
                    color: colorScheme.inversePrimary.withOpacity(0.3),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "No orders yet",
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      color: colorScheme.inversePrimary.withOpacity(0.5),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Your past orders will appear here",
                    style: GoogleFonts.montserrat(
                      fontSize: 13,
                      color: colorScheme.inversePrimary.withOpacity(0.35),
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return _OrderCard(order: order);
            },
          );
        },
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final AppOrder order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dateStr = _formatDate(order.createdAt);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: colorScheme.tertiary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Order #${order.id}",
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.inversePrimary,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: colorScheme.inversePrimary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status.toUpperCase(),
                    style: GoogleFonts.montserrat(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.inversePrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              dateStr,
              style: GoogleFonts.montserrat(
                fontSize: 12,
                color: colorScheme.inversePrimary.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 12),
            Divider(color: colorScheme.inversePrimary.withOpacity(0.1)),
            const SizedBox(height: 8),

            // Items
            ...order.items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Text(
                        "${item.quantity}x ",
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.inversePrimary,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.foodName,
                              style: GoogleFonts.montserrat(
                                color: colorScheme.inversePrimary,
                              ),
                            ),
                            if (item.addonsSummary.isNotEmpty)
                              Text(
                                item.addonsSummary,
                                style: GoogleFonts.montserrat(
                                  fontSize: 11,
                                  color: colorScheme.inversePrimary
                                      .withOpacity(0.5),
                                ),
                              ),
                          ],
                        ),
                      ),
                      Text(
                        "₺${(item.price * item.quantity).toStringAsFixed(0)}",
                        style: GoogleFonts.montserrat(
                          color: colorScheme.inversePrimary,
                        ),
                      ),
                    ],
                  ),
                )),

            const SizedBox(height: 8),
            Divider(color: colorScheme.inversePrimary.withOpacity(0.1)),
            const SizedBox(height: 4),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total",
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.inversePrimary,
                  ),
                ),
                Text(
                  "₺${order.totalPrice.toStringAsFixed(0)}",
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: colorScheme.inversePrimary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 14,
                    color: colorScheme.inversePrimary.withOpacity(0.5)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    order.deliveryAddress,
                    style: GoogleFonts.montserrat(
                      fontSize: 12,
                      color: colorScheme.inversePrimary.withOpacity(0.5),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String isoString) {
    try {
      final dt = DateTime.parse(isoString);
      return DateFormat("d MMM yyyy, HH:mm").format(dt);
    } catch (_) {
      return isoString;
    }
  }
}
