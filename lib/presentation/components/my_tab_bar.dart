import 'package:flutter/material.dart';
import 'package:food_delivery_app/domain/models/food.dart';

class MyTabBar extends StatelessWidget {
  final TabController tabController;

  const MyTabBar({super.key, required this.tabController});

  List<Tab> _buildCategoryTabs() {
    return FoodCategory.values.map((category) {
      return Tab(
        text: category.label[0].toUpperCase() + category.label.substring(1),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: tabController,
      dividerColor: Colors.transparent,
      indicatorColor: Theme.of(context).colorScheme.inversePrimary,
      labelColor: Theme.of(context).colorScheme.inversePrimary,
      unselectedLabelColor: Colors.white54,
      isScrollable: true,
      tabAlignment: TabAlignment.center,
      tabs: _buildCategoryTabs(),
    );
  }
}
