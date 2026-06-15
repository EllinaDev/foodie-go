// Food category enum
enum FoodCategory { burgers, shawarmas, sides, desserts, drinks }

extension FoodCategoryExtension on FoodCategory {
  String get label {
    switch (this) {
      case FoodCategory.burgers:
        return 'burgers';
      case FoodCategory.shawarmas:
        return 'shawarmas';
      case FoodCategory.sides:
        return 'sides';
      case FoodCategory.desserts:
        return 'desserts';
      case FoodCategory.drinks:
        return 'drinks';
    }
  }

  static FoodCategory fromString(String value) {
    return FoodCategory.values.firstWhere(
      (e) => e.label == value.toLowerCase(),
      orElse: () => FoodCategory.burgers,
    );
  }
}

// AddOn model
class AddOn {
  final int? id;
  String name;
  double price;

  AddOn({this.id, required this.name, required this.price});
}

// Food model
class Food {
  final int? id;
  final String name;
  final String description;
  final String imagePath;
  final double price;
  final FoodCategory category;
  List<AddOn> availableAddOns;

  Food({
    this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.category,
    required this.availableAddOns,
  });
}
