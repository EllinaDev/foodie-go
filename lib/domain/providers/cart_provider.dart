import 'package:flutter/material.dart';
import 'package:food_delivery_app/data/repositories/cart_repository.dart';
import 'package:food_delivery_app/domain/models/cart_item.dart';
import 'package:food_delivery_app/domain/models/food.dart';
import 'package:intl/intl.dart';

class CartProvider extends ChangeNotifier {
  final CartRepository _cartRepository = CartRepository();

  List<CartItem> _cart = [];
  bool _isLoading = false;
  String _deliveryAddress = '';

  List<CartItem> get cart => _cart;
  bool get isLoading => _isLoading;
  String get deliveryAddress => _deliveryAddress;

  /// Load cart from DB for a user
  Future<void> loadCart(int userId) async {
    _isLoading = true;
    notifyListeners();
    _cart = await _cartRepository.getCartItems(userId);
    _isLoading = false;
    notifyListeners();
  }

  /// Add food to cart (persisted in DB)
  Future<void> addToCart(
      int userId, Food food, List<AddOn> selectedAddons) async {
    await _cartRepository.addToCart(userId, food, selectedAddons);
    await loadCart(userId);
  }

  /// Remove from cart (persisted in DB)
  Future<void> removeFromCart(int userId, CartItem cartItem) async {
    await _cartRepository.removeFromCart(cartItem);
    await loadCart(userId);
  }

  /// Clear cart
  Future<void> clearCart(int userId) async {
    await _cartRepository.clearCart(userId);
    _cart = [];
    notifyListeners();
  }

  double getTotalPrice() {
    double total = 0.0;
    for (final cartItem in _cart) {
      double itemTotal = cartItem.food.price;
      for (final addon in cartItem.selectedAddon) {
        itemTotal += addon.price;
      }
      total += itemTotal * cartItem.quantity;
    }
    return total;
  }

  int getTotalItemCount() {
    return _cart.fold(0, (sum, item) => sum + item.quantity);
  }

  void updateDeliveryAddress(String address) {
    _deliveryAddress = address;
    notifyListeners();
  }

  String displayCartReceipt() {
    final receipt = StringBuffer();
    receipt.writeln("Here's your receipt.");
    receipt.writeln();
    receipt.writeln(DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now()));
    receipt.writeln();
    receipt.writeln("-------------");

    for (final cartItem in _cart) {
      receipt.writeln(
          "${cartItem.quantity} x ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}");
      if (cartItem.selectedAddon.isNotEmpty) {
        receipt.writeln("   Add-ons: ${_formatAddons(cartItem.selectedAddon)}");
      }
      receipt.writeln();
    }

    receipt.writeln("----------");
    receipt.writeln();
    receipt.writeln("Total items: ${getTotalItemCount()}");
    receipt.writeln("Total price: ${_formatPrice(getTotalPrice())}");
    receipt.writeln();
    receipt.writeln("Delivering to: $deliveryAddress");

    return receipt.toString();
  }

  String _formatPrice(double price) =>
      NumberFormat.currency(locale: 'tr_TR', symbol: '₺').format(price);

  String _formatAddons(List<AddOn> addons) => addons
      .map((addon) => "${addon.name} (+${_formatPrice(addon.price)})")
      .join(", ");
}
