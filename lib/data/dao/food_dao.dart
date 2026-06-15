import 'package:food_delivery_app/core/database/database_helper.dart';
import 'package:food_delivery_app/data/entities/food_entity.dart';

class FoodDao {
  final DatabaseHelper _db = DatabaseHelper.instance;

  /// Get all foods
  Future<List<FoodEntity>> getAllFoods() async {
    final db = await _db.database;
    final results = await db.query('foods', orderBy: 'category, name');
    return results.map((row) => FoodEntity.fromMap(row)).toList();
  }

  /// Get foods by category
  Future<List<FoodEntity>> getFoodsByCategory(String category) async {
    final db = await _db.database;
    final results = await db.query(
      'foods',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'name',
    );
    return results.map((row) => FoodEntity.fromMap(row)).toList();
  }

  /// Get a food by id
  Future<FoodEntity?> getFoodById(int id) async {
    final db = await _db.database;
    final results = await db.query(
      'foods',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (results.isEmpty) return null;
    return FoodEntity.fromMap(results.first);
  }

  /// Get all addons for a food
  Future<List<AddOnEntity>> getAddonsForFood(int foodId) async {
    final db = await _db.database;
    final results = await db.query(
      'addons',
      where: 'food_id = ?',
      whereArgs: [foodId],
    );
    return results.map((row) => AddOnEntity.fromMap(row)).toList();
  }

  /// Get an addon by id
  Future<AddOnEntity?> getAddonById(int id) async {
    final db = await _db.database;
    final results = await db.query(
      'addons',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (results.isEmpty) return null;
    return AddOnEntity.fromMap(results.first);
  }

  /// Search foods by name or description
  Future<List<FoodEntity>> searchFoods(String query) async {
    final db = await _db.database;
    final results = await db.query(
      'foods',
      where: 'name LIKE ? OR description LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    return results.map((row) => FoodEntity.fromMap(row)).toList();
  }
}
