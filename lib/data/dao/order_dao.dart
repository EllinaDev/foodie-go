import 'package:food_delivery_app/core/database/database_helper.dart';
import 'package:food_delivery_app/data/entities/order_entity.dart';

class OrderDao {
  final DatabaseHelper _db = DatabaseHelper.instance;

  /// Insert a new order; returns the new order id
  Future<int> insertOrder(OrderEntity order) async {
    final db = await _db.database;
    return await db.insert('orders', order.toMap()..remove('id'));
  }

  /// Insert an order item
  Future<int> insertOrderItem(OrderItemEntity item) async {
    final db = await _db.database;
    return await db.insert('order_items', item.toMap()..remove('id'));
  }

  /// Get all orders for a user, most recent first
  Future<List<OrderEntity>> getOrdersForUser(int userId) async {
    final db = await _db.database;
    final results = await db.query(
      'orders',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'created_at DESC',
    );
    return results.map((row) => OrderEntity.fromMap(row)).toList();
  }

  /// Get order by id
  Future<OrderEntity?> getOrderById(int id) async {
    final db = await _db.database;
    final results = await db.query(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (results.isEmpty) return null;
    return OrderEntity.fromMap(results.first);
  }

  /// Get items for a specific order
  Future<List<OrderItemEntity>> getItemsForOrder(int orderId) async {
    final db = await _db.database;
    final results = await db.query(
      'order_items',
      where: 'order_id = ?',
      whereArgs: [orderId],
    );
    return results.map((row) => OrderItemEntity.fromMap(row)).toList();
  }

  /// Update order status
  Future<int> updateOrderStatus(int orderId, String status) async {
    final db = await _db.database;
    return await db.update(
      'orders',
      {'status': status},
      where: 'id = ?',
      whereArgs: [orderId],
    );
  }
}
