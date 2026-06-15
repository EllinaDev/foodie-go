import 'package:flutter/material.dart';
import 'package:food_delivery_app/data/repositories/food_repository.dart';
import 'package:food_delivery_app/domain/models/food.dart';

class FoodProvider extends ChangeNotifier {
  final FoodRepository _foodRepository = FoodRepository();

  List<Food> _menu = [];
  bool _isLoading = false;

  List<Food> get menu => _menu;
  bool get isLoading => _isLoading;

  Future<void> loadMenu() async {
    _isLoading = true;
    notifyListeners();
    _menu = await _foodRepository.getAllFoods();
    _isLoading = false;
    notifyListeners();
  }

  List<Food> getByCategory(FoodCategory category) {
    return _menu.where((f) => f.category == category).toList();
  }
}
