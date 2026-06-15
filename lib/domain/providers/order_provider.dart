import 'package:flutter/material.dart';
import 'package:food_delivery_app/data/repositories/order_repository.dart';
import 'package:food_delivery_app/domain/models/cart_item.dart';
import 'package:food_delivery_app/domain/models/order.dart';

class OrderProvider extends ChangeNotifier {
  final OrderRepository _orderRepository = OrderRepository();

  List<AppOrder> _orders = [];
  AppOrder? _lastOrder;
  bool _isLoading = false;
  String? _error;

  List<AppOrder> get orders => _orders;
  AppOrder? get lastOrder => _lastOrder;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Place a new order
  Future<bool> placeOrder({
    required int userId,
    required List<CartItem> cartItems,
    required double totalPrice,
    required String deliveryAddress,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _lastOrder = await _orderRepository.placeOrder(
        userId: userId,
        cartItems: cartItems,
        totalPrice: totalPrice,
        deliveryAddress: deliveryAddress,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Load order history for a user
  Future<void> loadOrderHistory(int userId) async {
    _isLoading = true;
    notifyListeners();
    _orders = await _orderRepository.getOrderHistory(userId);
    _isLoading = false;
    notifyListeners();
  }
}
