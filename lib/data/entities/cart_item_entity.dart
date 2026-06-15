class CartItemEntity {
  final int? id;
  final int userId;
  final int foodId;
  int quantity;

  CartItemEntity({
    this.id,
    required this.userId,
    required this.foodId,
    this.quantity = 1,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'user_id': userId,
        'food_id': foodId,
        'quantity': quantity,
      };

  factory CartItemEntity.fromMap(Map<String, dynamic> map) => CartItemEntity(
        id: map['id'] as int?,
        userId: map['user_id'] as int,
        foodId: map['food_id'] as int,
        quantity: map['quantity'] as int,
      );
}

class CartItemAddonEntity {
  final int? id;
  final int cartItemId;
  final int addonId;

  CartItemAddonEntity({
    this.id,
    required this.cartItemId,
    required this.addonId,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'cart_item_id': cartItemId,
        'addon_id': addonId,
      };

  factory CartItemAddonEntity.fromMap(Map<String, dynamic> map) =>
      CartItemAddonEntity(
        id: map['id'] as int?,
        cartItemId: map['cart_item_id'] as int,
        addonId: map['addon_id'] as int,
      );
}
