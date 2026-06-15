class FoodEntity {
  final int? id;
  final String name;
  final String description;
  final String imagePath;
  final double price;
  final String category;

  FoodEntity({
    this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.category,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'description': description,
        'image_path': imagePath,
        'price': price,
        'category': category,
      };

  factory FoodEntity.fromMap(Map<String, dynamic> map) => FoodEntity(
        id: map['id'] as int?,
        name: map['name'] as String,
        description: map['description'] as String,
        imagePath: map['image_path'] as String,
        price: (map['price'] as num).toDouble(),
        category: map['category'] as String,
      );
}

class AddOnEntity {
  final int? id;
  final int foodId;
  final String name;
  final double price;

  AddOnEntity({
    this.id,
    required this.foodId,
    required this.name,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'food_id': foodId,
        'name': name,
        'price': price,
      };

  factory AddOnEntity.fromMap(Map<String, dynamic> map) => AddOnEntity(
        id: map['id'] as int?,
        foodId: map['food_id'] as int,
        name: map['name'] as String,
        price: (map['price'] as num).toDouble(),
      );
}
