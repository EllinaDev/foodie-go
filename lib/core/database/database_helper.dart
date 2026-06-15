import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    } else if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'food_delivery_v2.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Users table
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password_hash TEXT NOT NULL,
        address TEXT DEFAULT '',
        created_at TEXT NOT NULL
      )
    ''');

    // Foods table
    await db.execute('''
      CREATE TABLE foods (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        image_path TEXT NOT NULL,
        price REAL NOT NULL,
        category TEXT NOT NULL
      )
    ''');

    // AddOns table
    await db.execute('''
      CREATE TABLE addons (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        food_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        FOREIGN KEY (food_id) REFERENCES foods (id)
      )
    ''');

    // Cart items table
    await db.execute('''
      CREATE TABLE cart_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        food_id INTEGER NOT NULL,
        quantity INTEGER NOT NULL DEFAULT 1,
        FOREIGN KEY (user_id) REFERENCES users (id),
        FOREIGN KEY (food_id) REFERENCES foods (id)
      )
    ''');

    // Cart item addons junction table
    await db.execute('''
      CREATE TABLE cart_item_addons (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        cart_item_id INTEGER NOT NULL,
        addon_id INTEGER NOT NULL,
        FOREIGN KEY (cart_item_id) REFERENCES cart_items (id),
        FOREIGN KEY (addon_id) REFERENCES addons (id)
      )
    ''');

    // Orders table
    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        total_price REAL NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending',
        delivery_address TEXT NOT NULL,
        created_at TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id)
      )
    ''');

    // Order items table
    await db.execute('''
      CREATE TABLE order_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        order_id INTEGER NOT NULL,
        food_name TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        price REAL NOT NULL,
        addons_summary TEXT DEFAULT '',
        FOREIGN KEY (order_id) REFERENCES orders (id)
      )
    ''');

    // Seed menu data
    await _seedFoods(db);
  }

  Future<void> _seedFoods(Database db) async {
    final foods = [
      // Burgers
      {
        'name': 'Black Burgers',
        'description':
            'A unique burger with striking black buns and a premium beef patty.',
        'image_path': 'lib/assets/images/burgers/black-burgers.jpg',
        'price': 700.0,
        'category': 'burgers'
      },
      {
        'name': 'Cheese Burgers',
        'description':
            'The classic burger featuring a juicy patty and a thick slice of melted cheddar.',
        'image_path': 'lib/assets/images/burgers/cheese-burgers.jpg',
        'price': 650.0,
        'category': 'burgers'
      },
      {
        'name': 'Double Cheeseburgers',
        'description':
            'Two beef patties and two layers of cheese for double the satisfaction.',
        'image_path': 'lib/assets/images/burgers/double-cheeseburgers.jpg',
        'price': 800.0,
        'category': 'burgers'
      },
      {
        'name': 'Gravy Burgers',
        'description':
            'A savoury burger drenched in rich brown gravy, served open-faced.',
        'image_path': 'lib/assets/images/burgers/gravy-burgers.jpg',
        'price': 750.0,
        'category': 'burgers'
      },
      {
        'name': 'Veggiful Burgers',
        'description':
            'A meatless option packed with fresh vegetables and a hearty veggie patty.',
        'image_path': 'lib/assets/images/burgers/veggiful-burgers.jpg',
        'price': 680.0,
        'category': 'burgers'
      },
      // Desserts
      {
        'name': 'Brownies',
        'description': 'Fudgy chocolate brownies topped with crunchy walnuts.',
        'image_path': 'lib/assets/images/desserts/brownies.jpg',
        'price': 580.0,
        'category': 'desserts'
      },
      {
        'name': 'Cupcakes',
        'description':
            'Small cakes with sweet cream frosting and various fun toppings.',
        'image_path': 'lib/assets/images/desserts/cupcakes.jpg',
        'price': 550.0,
        'category': 'desserts'
      },
      {
        'name': 'Donuts',
        'description':
            'Soft, ring-shaped dough with sweet glaze or chocolate coating.',
        'image_path': 'lib/assets/images/desserts/donuts.jpg',
        'price': 520.0,
        'category': 'desserts'
      },
      {
        'name': 'Macarons',
        'description':
            'Delicate French cookies, crispy on the outside, chewy on the inside.',
        'image_path': 'lib/assets/images/desserts/macarons.jpg',
        'price': 600.0,
        'category': 'desserts'
      },
      {
        'name': 'Tiramisu',
        'description':
            'Classic Italian dessert layered with mascarpone cream and coffee.',
        'image_path': 'lib/assets/images/desserts/tiramisu.jpg',
        'price': 640.0,
        'category': 'desserts'
      },
      // Drinks
      {
        'name': 'Coffee',
        'description': 'A cup of warm coffee, available as Americano or Latte.',
        'image_path': 'lib/assets/images/drinks/coffee.jpg',
        'price': 550.0,
        'category': 'drinks'
      },
      {
        'name': 'Cocktail',
        'description':
            'A refreshing non-alcoholic blended beverage with vibrant flavors.',
        'image_path': 'lib/assets/images/drinks/cocktail.jpg',
        'price': 620.0,
        'category': 'drinks'
      },
      {
        'name': 'Iced Tea',
        'description': 'A classic sweet iced tea to quench your thirst.',
        'image_path': 'lib/assets/images/drinks/iced-tea.jpg',
        'price': 520.0,
        'category': 'drinks'
      },
      {
        'name': 'Soda',
        'description':
            'A cold, carbonated soft drink, choice of cola or orange flavor.',
        'image_path': 'lib/assets/images/drinks/soda.jpg',
        'price': 530.0,
        'category': 'drinks'
      },
      {
        'name': 'Water',
        'description': 'Bottled mineral water for pure hydration.',
        'image_path': 'lib/assets/images/drinks/water.jpg',
        'price': 500.0,
        'category': 'drinks'
      },
      // Shawarmas
      {
        'name': 'Lamb Shawarma',
        'description':
            'Thinly sliced, marinated lamb roasted and wrapped in pita bread.',
        'image_path': 'lib/assets/images/shawarma/lamb-shawarma.jpg',
        'price': 780.0,
        'category': 'shawarmas'
      },
      {
        'name': 'Regular Shawarma',
        'description':
            'Standard chicken or beef shawarma with authentic seasoning.',
        'image_path': 'lib/assets/images/shawarma/regular-shawarma.jpg',
        'price': 700.0,
        'category': 'shawarmas'
      },
      {
        'name': 'Sandwich Shawarma',
        'description':
            'Shawarma meat served inside a fully loaded sandwich roll.',
        'image_path': 'lib/assets/images/shawarma/sandwich-shawarma.jpg',
        'price': 720.0,
        'category': 'shawarmas'
      },
      {
        'name': 'Skewer Shawarma',
        'description':
            'Marinated shawarma pieces served on a skewer, great with rice or bread.',
        'image_path': 'lib/assets/images/shawarma/skewer-shawarma.jpg',
        'price': 800.0,
        'category': 'shawarmas'
      },
      {
        'name': 'Taco Shawarma',
        'description':
            'A fusion dish, serving shawarma meat in a crunchy taco shell.',
        'image_path': 'lib/assets/images/shawarma/taco-shawarma.jpg',
        'price': 740.0,
        'category': 'shawarmas'
      },
      // Sides
      {
        'name': 'Bread',
        'description':
            'Soft pita or toasted bread, perfect for dipping or accompanying main dishes.',
        'image_path': 'lib/assets/images/sides/bread.jpg',
        'price': 520.0,
        'category': 'sides'
      },
      {
        'name': 'Egg',
        'description': 'A simple side of sunny-side-up or scrambled eggs.',
        'image_path': 'lib/assets/images/sides/egg.jpg',
        'price': 510.0,
        'category': 'sides'
      },
      {
        'name': 'French Fries',
        'description':
            'Crispy golden fried potatoes served with your choice of dipping sauce.',
        'image_path': 'lib/assets/images/sides/french-fries.jpg',
        'price': 580.0,
        'category': 'sides'
      },
      {
        'name': 'Nuggets',
        'description': 'Crispy chicken nuggets, a popular and satisfying side.',
        'image_path': 'lib/assets/images/sides/nuggets.jpg',
        'price': 600.0,
        'category': 'sides'
      },
      {
        'name': 'Potato Chips',
        'description':
            'Thinly sliced, crunchy potato chips with savory seasoning.',
        'image_path': 'lib/assets/images/sides/potato-chips.jpg',
        'price': 540.0,
        'category': 'sides'
      },
    ];

    final addonsMap = {
      'Black Burgers': [
        {'name': 'Extra Bacon', 'price': 50.0},
        {'name': 'Extra Black Bun', 'price': 30.0},
        {'name': 'Spicy Sauce', 'price': 15.0}
      ],
      'Cheese Burgers': [
        {'name': 'Extra Cheese', 'price': 25.0},
        {'name': 'Extra Patty', 'price': 60.0},
        {'name': 'Pickles', 'price': 15.0}
      ],
      'Double Cheeseburgers': [
        {'name': 'Onion Rings', 'price': 40.0},
        {'name': 'Jalapeños', 'price': 20.0},
        {'name': 'BBQ Sauce', 'price': 15.0}
      ],
      'Gravy Burgers': [
        {'name': 'Extra Gravy', 'price': 30.0},
        {'name': 'Mashed Potato', 'price': 70.0},
        {'name': 'Mushroom', 'price': 25.0}
      ],
      'Veggiful Burgers': [
        {'name': 'Extra Avocado', 'price': 40.0},
        {'name': 'Vegan Cheese', 'price': 35.0},
        {'name': 'Hummus Spread', 'price': 25.0}
      ],
      'Brownies': [
        {'name': 'Vanilla Ice Cream', 'price': 50.0},
        {'name': 'Chocolate Syrup', 'price': 20.0},
        {'name': 'Extra Nuts', 'price': 15.0}
      ],
      'Cupcakes': [
        {'name': 'Sprinkles', 'price': 10.0},
        {'name': 'Grated Cheese', 'price': 15.0},
        {'name': 'Custom Topping', 'price': 35.0}
      ],
      'Donuts': [
        {'name': 'Chocolate Glaze', 'price': 20.0},
        {'name': 'Strawberry Filling', 'price': 25.0},
        {'name': 'Dipping Sauce', 'price': 15.0}
      ],
      'Macarons': [
        {'name': 'Box Packaging', 'price': 30.0},
        {'name': 'Gold Flakes', 'price': 80.0},
        {'name': 'Custom Color', 'price': 20.0}
      ],
      'Tiramisu': [
        {'name': 'Extra Cocoa Powder', 'price': 15.0},
        {'name': 'Liqueur Shot', 'price': 100.0},
        {'name': 'Berries', 'price': 40.0}
      ],
      'Coffee': [
        {'name': 'Extra Shot Espresso', 'price': 35.0},
        {'name': 'Vanilla Syrup', 'price': 25.0},
        {'name': 'Oat Milk Substitute', 'price': 45.0}
      ],
      'Cocktail': [
        {'name': 'Extra Ice', 'price': 0.0},
        {'name': 'Mint Garnish', 'price': 15.0},
        {'name': 'Extra Sweetener', 'price': 20.0}
      ],
      'Iced Tea': [
        {'name': 'Lemon Slice', 'price': 10.0},
        {'name': 'Less Sugar', 'price': 0.0},
        {'name': 'Jelly Topping', 'price': 20.0}
      ],
      'Soda': [
        {'name': 'Cherry Flavor', 'price': 20.0},
        {'name': 'Slushy Ice', 'price': 30.0},
        {'name': 'Bigger Size', 'price': 45.0}
      ],
      'Water': [
        {'name': 'Chilled', 'price': 10.0},
        {'name': 'Room Temperature', 'price': 0.0},
        {'name': 'Lemon Infused', 'price': 25.0}
      ],
      'Lamb Shawarma': [
        {'name': 'Tahini Sauce', 'price': 25.0},
        {'name': 'Extra Lamb', 'price': 80.0},
        {'name': 'Pickled Turnips', 'price': 20.0}
      ],
      'Regular Shawarma': [
        {'name': 'Garlic Sauce', 'price': 20.0},
        {'name': 'Hummus', 'price': 30.0},
        {'name': 'Extra Salad', 'price': 15.0}
      ],
      'Sandwich Shawarma': [
        {'name': 'Pita Bread Upgrade', 'price': 30.0},
        {'name': 'Hot Sauce', 'price': 15.0},
        {'name': 'Feta Cheese', 'price': 40.0}
      ],
      'Skewer Shawarma': [
        {'name': 'Extra Skewer', 'price': 100.0},
        {'name': 'Rice Pilaf', 'price': 70.0},
        {'name': 'Yogurt Dip', 'price': 25.0}
      ],
      'Taco Shawarma': [
        {'name': 'Guacamole', 'price': 45.0},
        {'name': 'Salsa', 'price': 20.0},
        {'name': 'Shredded Cheese', 'price': 25.0}
      ],
      'Bread': [
        {'name': 'Garlic Butter', 'price': 25.0},
        {'name': 'Olive Oil Dip', 'price': 20.0},
        {'name': 'Herb Seasoning', 'price': 15.0}
      ],
      'Egg': [
        {'name': 'Sunny Side Up', 'price': 0.0},
        {'name': 'Omelette Style', 'price': 15.0},
        {'name': 'Extra Yolk', 'price': 10.0}
      ],
      'French Fries': [
        {'name': 'Cheese Sauce', 'price': 30.0},
        {'name': 'Truffle Oil', 'price': 55.0},
        {'name': 'Spicy Mayo', 'price': 20.0}
      ],
      'Nuggets': [
        {'name': 'Extra Dipping Sauce', 'price': 15.0},
        {'name': '5 Pcs Extra', 'price': 100.0},
        {'name': 'Lemon Pepper Seasoning', 'price': 25.0}
      ],
      'Potato Chips': [
        {'name': 'Sour Cream Dip', 'price': 30.0},
        {'name': 'Cheddar Seasoning', 'price': 20.0},
        {'name': 'Large Bag', 'price': 50.0}
      ],
    };

    for (final food in foods) {
      final foodId = await db.insert('foods', food);
      final addonList = addonsMap[food['name']] ?? [];
      for (final addon in addonList) {
        await db.insert('addons', {
          'food_id': foodId,
          'name': addon['name'],
          'price': addon['price'],
        });
      }
    }
  }
}
