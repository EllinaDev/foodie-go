class OrderEntity {
  final int? id;
  final int userId;
  final double totalPrice;
  final String status;
  final String deliveryAddress;
  final String createdAt;

  OrderEntity({
    this.id,
    required this.userId,
    required this.totalPrice,
    this.status = 'pending',
    required this.deliveryAddress,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'user_id': userId,
        'total_price': totalPrice,
        'status': status,
        'delivery_address': deliveryAddress,
        'created_at': createdAt,
      };

  factory OrderEntity.fromMap(Map<String, dynamic> map) => OrderEntity(
        id: map['id'] as int?,
        userId: map['user_id'] as int,
        totalPrice: (map['total_price'] as num).toDouble(),
        status: map['status'] as String,
        deliveryAddress: map['delivery_address'] as String,
        createdAt: map['created_at'] as String,
      );
}

class OrderItemEntity {
  final int? id;
  final int orderId;
  final String foodName;
  final int quantity;
  final double price;
  final String addonsSummary;

  OrderItemEntity({
    this.id,
    required this.orderId,
    required this.foodName,
    required this.quantity,
    required this.price,
    this.addonsSummary = '',
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'order_id': orderId,
        'food_name': foodName,
        'quantity': quantity,
        'price': price,
        'addons_summary': addonsSummary,
      };

  factory OrderItemEntity.fromMap(Map<String, dynamic> map) => OrderItemEntity(
        id: map['id'] as int?,
        orderId: map['order_id'] as int,
        foodName: map['food_name'] as String,
        quantity: map['quantity'] as int,
        price: (map['price'] as num).toDouble(),
        addonsSummary: map['addons_summary'] as String? ?? '',
      );
}
