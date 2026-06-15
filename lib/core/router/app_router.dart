import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/presentation/screens/splash_screen.dart';
import 'package:food_delivery_app/presentation/screens/login_page.dart';
import 'package:food_delivery_app/presentation/screens/register_page.dart';
import 'package:food_delivery_app/presentation/screens/home_page.dart';
import 'package:food_delivery_app/presentation/screens/food_page.dart';
import 'package:food_delivery_app/presentation/screens/cart_page.dart';
import 'package:food_delivery_app/presentation/screens/payment_page.dart';
import 'package:food_delivery_app/presentation/screens/delivery_progress_page.dart';
import 'package:food_delivery_app/presentation/screens/order_history_page.dart';
import 'package:food_delivery_app/presentation/screens/profile_page.dart';
import 'package:food_delivery_app/presentation/screens/settings_page.dart';
import 'package:food_delivery_app/domain/models/food.dart';

GoRouter createRouter(BuildContext context) {
  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final authProvider = context.read<AuthProvider>();
      final isLoggedIn = authProvider.isLoggedIn;
      final location = state.matchedLocation;

      final publicRoutes = ['/splash', '/login', '/register'];
      final isPublic = publicRoutes.contains(location);

      if (!isLoggedIn && !isPublic) return '/login';
      if (isLoggedIn && location == '/login') return '/home';
      if (isLoggedIn && location == '/register') return '/home';
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/food',
        name: 'food',
        builder: (context, state) {
          final food = state.extra as Food;
          return FoodPage(food: food);
        },
      ),
      GoRoute(
        path: '/cart',
        name: 'cart',
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: '/payment',
        name: 'payment',
        builder: (context, state) => const PaymentPage(),
      ),
      GoRoute(
        path: '/delivery',
        name: 'delivery',
        builder: (context, state) => const DeliveryProgressPage(),
      ),
      GoRoute(
        path: '/orders',
        name: 'orders',
        builder: (context, state) => const OrderHistoryPage(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
