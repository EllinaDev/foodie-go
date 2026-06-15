import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';
import 'package:food_delivery_app/domain/providers/order_provider.dart';
import 'package:food_delivery_app/presentation/components/my_button.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;

  Future<void> _userTappedPay() async {
    if (!formKey.currentState!.validate()) return;

    final auth = context.read<AuthProvider>();
    final cart = context.read<CartProvider>();
    final orderProvider = context.read<OrderProvider>();

    if (auth.currentUser == null) return;

    final success = await orderProvider.placeOrder(
      userId: auth.currentUser!.id,
      cartItems: cart.cart,
      totalPrice: cart.getTotalPrice(),
      deliveryAddress: cart.deliveryAddress,
    );

    if (success && mounted) {
      // Show receipt
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: Text(
            "Order Confirmed!",
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ),
          content: SingleChildScrollView(
            child: Text(
              cart.displayCartReceipt(),
              style: GoogleFonts.sourceCodePro(fontSize: 12),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                // Clear cart, then go to delivery
                await cart.clearCart(auth.currentUser!.id);
                if (mounted) {
                  Navigator.pop(context);
                  context.go('/delivery');
                }
              },
              child: Text("Track Order",
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text("Payment", style: GoogleFonts.montserrat()),
        backgroundColor: colorScheme.tertiary,
        foregroundColor: colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          CreditCardWidget(
            cardNumber: cardNumber,
            expiryDate: expiryDate,
            cardHolderName: cardHolderName,
            cvvCode: cvvCode,
            showBackView: isCvvFocused,
            onCreditCardWidgetChange: (_) {},
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CreditCardForm(
                    cardNumber: cardNumber,
                    expiryDate: expiryDate,
                    cardHolderName: cardHolderName,
                    cvvCode: cvvCode,
                    onCreditCardModelChange: (model) {
                      setState(() {
                        cardNumber = model.cardNumber;
                        expiryDate = model.expiryDate;
                        cardHolderName = model.cardHolderName;
                        cvvCode = model.cvvCode;
                        isCvvFocused = model.isCvvFocused;
                      });
                    },
                    formKey: formKey,
                  ),

                  // Order summary
                  Consumer<CartProvider>(
                    builder: (context, cart, _) => Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Order Total:",
                              style: GoogleFonts.montserrat(
                                  color: colorScheme.inversePrimary)),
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
                  ),

                  const SizedBox(height: 8),
                  Consumer<OrderProvider>(
                    builder: (context, order, _) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: MyButton(
                        buttonText:
                            order.isLoading ? "Processing..." : "Pay Now",
                        onTap: order.isLoading ? null : _userTappedPay,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
