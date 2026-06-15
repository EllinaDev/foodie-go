class OrderItem {
  final int? id;
  final String foodName;
  final int quantity;
  final double price;
  final String addonsSummary;

  OrderItem({
    this.id,
    required this.foodName,
    required this.quantity,
    required this.price,
    this.addonsSummary = '',
  });
}

class AppOrder {
  final int id;
  final int userId;
  final double totalPrice;
  final String status;
  final String deliveryAddress;
  final String createdAt;
  final List<OrderItem> items;

  AppOrder({
    required this.id,
    required this.userId,
    required this.totalPrice,
    required this.status,
    required this.deliveryAddress,
    required this.createdAt,
    required this.items,
  });
}
