import 'package:food_delivery_app/data/dao/order_dao.dart';
import 'package:food_delivery_app/data/entities/order_entity.dart';
import 'package:food_delivery_app/domain/models/cart_item.dart';
import 'package:food_delivery_app/domain/models/order.dart';

class OrderRepository {
  final OrderDao _orderDao = OrderDao();

  /// Place an order from current cart items
  Future<AppOrder> placeOrder({
    required int userId,
    required List<CartItem> cartItems,
    required double totalPrice,
    required String deliveryAddress,
  }) async {
    final now = DateTime.now().toIso8601String();

    final orderId = await _orderDao.insertOrder(
      OrderEntity(
        userId: userId,
        totalPrice: totalPrice,
        status: 'confirmed',
        deliveryAddress: deliveryAddress,
        createdAt: now,
      ),
    );

    final orderItems = <OrderItem>[];
    for (final cartItem in cartItems) {
      final addonSummary = cartItem.selectedAddon
          .map((a) => a.name)
          .join(', ');

      final itemPrice = cartItem.food.price +
          cartItem.selectedAddon.fold(0.0, (sum, a) => sum + a.price);

      await _orderDao.insertOrderItem(
        OrderItemEntity(
          orderId: orderId,
          foodName: cartItem.food.name,
          quantity: cartItem.quantity,
          price: itemPrice,
          addonsSummary: addonSummary,
        ),
      );

      orderItems.add(OrderItem(
        foodName: cartItem.food.name,
        quantity: cartItem.quantity,
        price: itemPrice,
        addonsSummary: addonSummary,
      ));
    }

    return AppOrder(
      id: orderId,
      userId: userId,
      totalPrice: totalPrice,
      status: 'confirmed',
      deliveryAddress: deliveryAddress,
      createdAt: now,
      items: orderItems,
    );
  }

  /// Get order history for a user
  Future<List<AppOrder>> getOrderHistory(int userId) async {
    final orderEntities = await _orderDao.getOrdersForUser(userId);
    final orders = <AppOrder>[];

    for (final orderEntity in orderEntities) {
      final itemEntities =
          await _orderDao.getItemsForOrder(orderEntity.id!);
      final items = itemEntities
          .map((e) => OrderItem(
                id: e.id,
                foodName: e.foodName,
                quantity: e.quantity,
                price: e.price,
                addonsSummary: e.addonsSummary,
              ))
          .toList();

      orders.add(AppOrder(
        id: orderEntity.id!,
        userId: orderEntity.userId,
        totalPrice: orderEntity.totalPrice,
        status: orderEntity.status,
        deliveryAddress: orderEntity.deliveryAddress,
        createdAt: orderEntity.createdAt,
        items: items,
      ));
    }

    return orders;
  }
}
