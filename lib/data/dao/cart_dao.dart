import 'package:food_delivery_app/core/database/database_helper.dart';
import 'package:food_delivery_app/data/entities/cart_item_entity.dart';

class CartDao {
  final DatabaseHelper _db = DatabaseHelper.instance;

  /// Get all cart items for a user
  Future<List<CartItemEntity>> getCartItemsForUser(int userId) async {
    final db = await _db.database;
    final results = await db.query(
      'cart_items',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
    return results.map((row) => CartItemEntity.fromMap(row)).toList();
  }

  /// Insert a new cart item; returns new id
  Future<int> insertCartItem(CartItemEntity item) async {
    final db = await _db.database;
    final map = item.toMap()..remove('id');
    return await db.insert('cart_items', map);
  }

  /// Update quantity of a cart item
  Future<int> updateQuantity(int cartItemId, int quantity) async {
    final db = await _db.database;
    return await db.update(
      'cart_items',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [cartItemId],
    );
  }

  /// Delete a cart item
  Future<int> deleteCartItem(int cartItemId) async {
    final db = await _db.database;
    // Delete associated addons first
    await db.delete(
      'cart_item_addons',
      where: 'cart_item_id = ?',
      whereArgs: [cartItemId],
    );
    return await db.delete(
      'cart_items',
      where: 'id = ?',
      whereArgs: [cartItemId],
    );
  }

  /// Clear all cart items for a user
  Future<void> clearCart(int userId) async {
    final db = await _db.database;
    // Get cart item ids first
    final items = await db.query(
      'cart_items',
      columns: ['id'],
      where: 'user_id = ?',
      whereArgs: [userId],
    );
    for (final item in items) {
      await db.delete(
        'cart_item_addons',
        where: 'cart_item_id = ?',
        whereArgs: [item['id']],
      );
    }
    await db.delete(
      'cart_items',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
  }

  /// Get addons for a cart item
  Future<List<CartItemAddonEntity>> getAddonsForCartItem(int cartItemId) async {
    final db = await _db.database;
    final results = await db.query(
      'cart_item_addons',
      where: 'cart_item_id = ?',
      whereArgs: [cartItemId],
    );
    return results.map((row) => CartItemAddonEntity.fromMap(row)).toList();
  }

  /// Insert addon for a cart item
  Future<int> insertCartItemAddon(CartItemAddonEntity addon) async {
    final db = await _db.database;
    return await db.insert('cart_item_addons', addon.toMap()..remove('id'));
  }

  /// Find existing cart item matching food + addons
  Future<CartItemEntity?> findMatchingCartItem(
      int userId, int foodId, List<int> addonIds) async {
    final items = await getCartItemsForUser(userId);
    for (final item in items) {
      if (item.foodId != foodId) continue;
      final existingAddons = await getAddonsForCartItem(item.id!);
      final existingIds = existingAddons.map((a) => a.addonId).toList()..sort();
      final newIds = List<int>.from(addonIds)..sort();
      if (existingIds.toString() == newIds.toString()) return item;
    }
    return null;
  }
}
