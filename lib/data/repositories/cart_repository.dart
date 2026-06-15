import 'package:food_delivery_app/data/dao/cart_dao.dart';
import 'package:food_delivery_app/data/dao/food_dao.dart';
import 'package:food_delivery_app/data/entities/cart_item_entity.dart';
import 'package:food_delivery_app/domain/models/cart_item.dart';
import 'package:food_delivery_app/domain/models/food.dart';

class CartRepository {
  final CartDao _cartDao = CartDao();
  final FoodDao _foodDao = FoodDao();

  Future<Food> _buildFoodModel(int foodId) async {
    final foodEntity = await _foodDao.getFoodById(foodId);
    final addonEntities = await _foodDao.getAddonsForFood(foodId);
    final addons = addonEntities
        .map((a) => AddOn(id: a.id, name: a.name, price: a.price))
        .toList();
    return Food(
      id: foodEntity!.id,
      name: foodEntity.name,
      description: foodEntity.description,
      imagePath: foodEntity.imagePath,
      price: foodEntity.price,
      category: FoodCategoryExtension.fromString(foodEntity.category),
      availableAddOns: addons,
    );
  }

  /// Get all cart items for a user as domain models
  Future<List<CartItem>> getCartItems(int userId) async {
    final itemEntities = await _cartDao.getCartItemsForUser(userId);
    final cartItems = <CartItem>[];

    for (final itemEntity in itemEntities) {
      final food = await _buildFoodModel(itemEntity.foodId);
      final addonEntities =
          await _cartDao.getAddonsForCartItem(itemEntity.id!);

      final selectedAddons = <AddOn>[];
      for (final cartAddon in addonEntities) {
        final addonEntity = await _foodDao.getAddonById(cartAddon.addonId);
        if (addonEntity != null) {
          selectedAddons.add(AddOn(
            id: addonEntity.id,
            name: addonEntity.name,
            price: addonEntity.price,
          ));
        }
      }

      cartItems.add(CartItem(
        id: itemEntity.id,
        food: food,
        selectedAddon: selectedAddons,
        quantity: itemEntity.quantity,
      ));
    }

    return cartItems;
  }

  /// Add a food item to cart with selected addons
  Future<void> addToCart(
      int userId, Food food, List<AddOn> selectedAddons) async {
    final addonIds = selectedAddons.map((a) => a.id!).toList();
    final existing =
        await _cartDao.findMatchingCartItem(userId, food.id!, addonIds);

    if (existing != null) {
      await _cartDao.updateQuantity(existing.id!, existing.quantity + 1);
    } else {
      final cartItemId = await _cartDao.insertCartItem(
        CartItemEntity(userId: userId, foodId: food.id!, quantity: 1),
      );
      for (final addonId in addonIds) {
        await _cartDao.insertCartItemAddon(
          CartItemAddonEntity(cartItemId: cartItemId, addonId: addonId),
        );
      }
    }
  }

  /// Remove or decrement a cart item
  Future<void> removeFromCart(CartItem cartItem) async {
    if (cartItem.id == null) return;
    if (cartItem.quantity > 1) {
      await _cartDao.updateQuantity(cartItem.id!, cartItem.quantity - 1);
    } else {
      await _cartDao.deleteCartItem(cartItem.id!);
    }
  }

  /// Clear all cart items for user
  Future<void> clearCart(int userId) async {
    await _cartDao.clearCart(userId);
  }
}
