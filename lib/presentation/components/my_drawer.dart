import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/presentation/components/my_drawer_tile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final auth = context.read<AuthProvider>();

    return Drawer(
      backgroundColor: colorScheme.surface,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 80.0),
            child: Icon(
              Icons.food_bank_rounded,
              size: 80,
              color: colorScheme.inversePrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            auth.currentUser?.username ?? 'Guest',
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w600,
              color: colorScheme.inversePrimary,
            ),
          ),
          Text(
            auth.currentUser?.email ?? '',
            style: GoogleFonts.montserrat(
              fontSize: 12,
              color: colorScheme.inversePrimary.withOpacity(0.5),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Divider(
              color: colorScheme.inversePrimary.withOpacity(0.2),
            ),
          ),
          MyDrawerTile(
            textTile: "Home",
            iconTile: Icons.home_rounded,
            onTap: () {
              Navigator.pop(context);
              context.go('/home');
            },
          ),
          MyDrawerTile(
            textTile: "My Profile",
            iconTile: Icons.person_rounded,
            onTap: () {
              Navigator.pop(context);
              context.push('/profile');
            },
          ),
          MyDrawerTile(
            textTile: "Order History",
            iconTile: Icons.receipt_long_rounded,
            onTap: () {
              Navigator.pop(context);
              context.push('/orders');
            },
          ),
          MyDrawerTile(
            textTile: "Settings",
            iconTile: Icons.settings_rounded,
            onTap: () {
              Navigator.pop(context);
              context.push('/settings');
            },
          ),
          const Spacer(),
          MyDrawerTile(
            textTile: "Log Out",
            iconTile: Icons.logout_rounded,
            onTap: () {
              auth.logout();
              Navigator.pop(context);
              context.go('/login');
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
