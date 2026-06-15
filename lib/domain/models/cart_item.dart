import 'package:food_delivery_app/domain/models/food.dart';

class CartItem {
  final int? id;
  final Food food;
  List<AddOn> selectedAddon;
  int quantity;

  CartItem({
    this.id,
    required this.food,
    required this.selectedAddon,
    this.quantity = 1,
  });
}
