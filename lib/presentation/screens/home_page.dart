import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/models/food.dart';
import 'package:food_delivery_app/domain/providers/food_provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';
import 'package:food_delivery_app/presentation/components/my_drawer.dart';
import 'package:food_delivery_app/presentation/components/my_tab_bar.dart';
import 'package:food_delivery_app/presentation/components/my_food_tile.dart';
import 'package:food_delivery_app/presentation/components/my_sliver_app_bar.dart';
import 'package:food_delivery_app/presentation/components/my_description_box.dart';
import 'package:food_delivery_app/presentation/components/my_current_location.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: FoodCategory.values.length, vsync: this);

    // Load menu and cart after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final foodProvider = context.read<FoodProvider>();
      final auth = context.read<AuthProvider>();
      final cartProvider = context.read<CartProvider>();

      if (foodProvider.menu.isEmpty) {
        await foodProvider.loadMenu();
      }
      if (auth.currentUser != null) {
        await cartProvider.loadCart(auth.currentUser!.id);
        if (auth.currentUser!.address.isNotEmpty) {
          cartProvider.updateDeliveryAddress(auth.currentUser!.address);
        }
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Widget> _getFoodInThisCategory(List<Food> fullMenu) {
    return FoodCategory.values.map((category) {
      final categoryMenu =
          fullMenu.where((f) => f.category == category).toList();

      return ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: categoryMenu.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final food = categoryMenu[index];
          return MyFoodTile(
            food: food,
            onTap: () => context.push('/food', extra: food),
          );
        },
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MyDrawer(),
      body: Consumer<FoodProvider>(
        builder: (context, foodProvider, _) {
          if (foodProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              MySliverAppBar(
                title: MyTabBar(tabController: _tabController),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Divider(
                      indent: 24,
                      endIndent: 24,
                      color: Theme.of(context).colorScheme.tertiary,
                    ),
                    const MyCurrentLocation(),
                    const MyDescriptionBox(),
                  ],
                ),
              ),
            ],
            body: TabBarView(
              controller: _tabController,
              children: _getFoodInThisCategory(foodProvider.menu),
            ),
          );
        },
      ),
    );
  }
}
