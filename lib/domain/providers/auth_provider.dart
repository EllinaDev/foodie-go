import 'package:flutter/material.dart';
import 'package:food_delivery_app/data/repositories/user_repository.dart';
import 'package:food_delivery_app/domain/models/user.dart';

class AuthProvider extends ChangeNotifier {
  final UserRepository _userRepository = UserRepository();

  AppUser? _currentUser;
  bool _isLoading = false;
  String? _error;

  AppUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _currentUser != null;

  /// Login with email and password
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentUser = await _userRepository.login(
        email: email,
        password: password,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Register a new user
  Future<bool> register(String username, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentUser = await _userRepository.register(
        username: username,
        email: email,
        password: password,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Logout
  void logout() {
    _currentUser = null;
    _error = null;
    notifyListeners();
  }

  /// Update address
  Future<void> updateAddress(String address) async {
    if (_currentUser == null) return;
    await _userRepository.updateAddress(_currentUser!.id, address);
    _currentUser = _currentUser!.copyWith(address: address);
    notifyListeners();
  }

  /// Update username
  Future<void> updateUsername(String username) async {
    if (_currentUser == null) return;
    await _userRepository.updateUsername(_currentUser!.id, username);
    _currentUser = _currentUser!.copyWith(username: username);
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
