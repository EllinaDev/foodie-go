import 'package:food_delivery_app/core/database/database_helper.dart';
import 'package:food_delivery_app/data/entities/user_entity.dart';

class UserDao {
  final DatabaseHelper _db = DatabaseHelper.instance;

  /// Insert a new user; returns the new row id
  Future<int> insertUser(UserEntity user) async {
    final db = await _db.database;
    return await db.insert('users', user.toMap()..remove('id'));
  }

  /// Find a user by email
  Future<UserEntity?> findByEmail(String email) async {
    final db = await _db.database;
    final results = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (results.isEmpty) return null;
    return UserEntity.fromMap(results.first);
  }

  /// Find a user by id
  Future<UserEntity?> findById(int id) async {
    final db = await _db.database;
    final results = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (results.isEmpty) return null;
    return UserEntity.fromMap(results.first);
  }

  /// Update user address
  Future<int> updateAddress(int userId, String address) async {
    final db = await _db.database;
    return await db.update(
      'users',
      {'address': address},
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  /// Update username
  Future<int> updateUsername(int userId, String username) async {
    final db = await _db.database;
    return await db.update(
      'users',
      {'username': username},
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  /// Check if email already exists
  Future<bool> emailExists(String email) async {
    final db = await _db.database;
    final results = await db.query(
      'users',
      columns: ['id'],
      where: 'email = ?',
      whereArgs: [email],
    );
    return results.isNotEmpty;
  }
}
