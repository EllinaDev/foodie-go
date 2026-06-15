import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:food_delivery_app/data/dao/user_dao.dart';
import 'package:food_delivery_app/data/entities/user_entity.dart';
import 'package:food_delivery_app/domain/models/user.dart';

class UserRepository {
  final UserDao _userDao = UserDao();

  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    return sha256.convert(bytes).toString();
  }

  /// Register a new user. Throws if email already exists.
  Future<AppUser> register({
    required String username,
    required String email,
    required String password,
  }) async {
    if (await _userDao.emailExists(email)) {
      throw Exception('Email already registered');
    }

    final entity = UserEntity(
      username: username,
      email: email,
      passwordHash: _hashPassword(password),
      address: '',
      createdAt: DateTime.now().toIso8601String(),
    );

    final id = await _userDao.insertUser(entity);
    return AppUser(
      id: id,
      username: username,
      email: email,
      address: '',
      createdAt: entity.createdAt,
    );
  }

  /// Login with email and password. Throws if credentials are invalid.
  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    final entity = await _userDao.findByEmail(email);
    if (entity == null) {
      throw Exception('User not found');
    }

    if (entity.passwordHash != _hashPassword(password)) {
      throw Exception('Incorrect password');
    }

    return AppUser(
      id: entity.id!,
      username: entity.username,
      email: entity.email,
      address: entity.address,
      createdAt: entity.createdAt,
    );
  }

  /// Get user by id
  Future<AppUser?> getUserById(int id) async {
    final entity = await _userDao.findById(id);
    if (entity == null) return null;
    return AppUser(
      id: entity.id!,
      username: entity.username,
      email: entity.email,
      address: entity.address,
      createdAt: entity.createdAt,
    );
  }

  /// Update delivery address
  Future<void> updateAddress(int userId, String address) async {
    await _userDao.updateAddress(userId, address);
  }

  /// Update username
  Future<void> updateUsername(int userId, String username) async {
    await _userDao.updateUsername(userId, username);
  }
}
