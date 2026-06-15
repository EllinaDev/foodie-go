import 'package:food_delivery_app/data/dao/food_dao.dart';
import 'package:food_delivery_app/data/entities/food_entity.dart';
import 'package:food_delivery_app/domain/models/food.dart';

class FoodRepository {
  final FoodDao _foodDao = FoodDao();

  /// Convert entity + addon entities to domain Food model
  Future<Food> _entityToModel(FoodEntity entity) async {
    final addonEntities = await _foodDao.getAddonsForFood(entity.id!);
    final addons = addonEntities
        .map((a) => AddOn(id: a.id, name: a.name, price: a.price))
        .toList();

    return Food(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      imagePath: entity.imagePath,
      price: entity.price,
      category: FoodCategoryExtension.fromString(entity.category),
      availableAddOns: addons,
    );
  }

  /// Get all foods as domain models
  Future<List<Food>> getAllFoods() async {
    final entities = await _foodDao.getAllFoods();
    final foods = <Food>[];
    for (final entity in entities) {
      foods.add(await _entityToModel(entity));
    }
    return foods;
  }

  /// Get foods by category
  Future<List<Food>> getFoodsByCategory(FoodCategory category) async {
    final entities = await _foodDao.getFoodsByCategory(category.label);
    final foods = <Food>[];
    for (final entity in entities) {
      foods.add(await _entityToModel(entity));
    }
    return foods;
  }

  /// Get food by id
  Future<Food?> getFoodById(int id) async {
    final entity = await _foodDao.getFoodById(id);
    if (entity == null) return null;
    return _entityToModel(entity);
  }

  /// Search foods
  Future<List<Food>> searchFoods(String query) async {
    final entities = await _foodDao.searchFoods(query);
    final foods = <Food>[];
    for (final entity in entities) {
      foods.add(await _entityToModel(entity));
    }
    return foods;
  }
}
