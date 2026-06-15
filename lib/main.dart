import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/core/router/app_router.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';
import 'package:food_delivery_app/domain/providers/food_provider.dart';
import 'package:food_delivery_app/domain/providers/order_provider.dart';
import 'package:food_delivery_app/domain/providers/theme_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => FoodProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    final router = createRouter(context);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: themeProvider.themeData,
      routerConfig: router,
    );
  }
}
