import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/domain/providers/cart_provider.dart';
import 'package:food_delivery_app/presentation/components/my_button.dart';
import 'package:food_delivery_app/presentation/components/my_textfield.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late TextEditingController _usernameController;
  late TextEditingController _addressController;
  bool _editingUsername = false;
  bool _editingAddress = false;

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthProvider>();
    _usernameController =
        TextEditingController(text: auth.currentUser?.username ?? '');
    _addressController =
        TextEditingController(text: auth.currentUser?.address ?? '');
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _saveUsername() async {
    final auth = context.read<AuthProvider>();
    await auth.updateUsername(_usernameController.text.trim());
    setState(() => _editingUsername = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Username updated")),
      );
    }
  }

  Future<void> _saveAddress() async {
    final auth = context.read<AuthProvider>();
    final newAddress = _addressController.text.trim();
    await auth.updateAddress(newAddress);
    if (mounted) {
      context.read<CartProvider>().updateDeliveryAddress(newAddress);
    }
    setState(() => _editingAddress = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Address updated")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        final user = auth.currentUser;

        return Scaffold(
          backgroundColor: colorScheme.surface,
          appBar: AppBar(
            title: Text("My Profile", style: GoogleFonts.montserrat()),
            backgroundColor: colorScheme.tertiary,
            foregroundColor: colorScheme.inversePrimary,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Avatar
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colorScheme.inversePrimary.withOpacity(0.12),
                  ),
                  child: Icon(
                    Icons.person_rounded,
                    size: 50,
                    color: colorScheme.inversePrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user?.username ?? '',
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.inversePrimary,
                  ),
                ),
                Text(
                  user?.email ?? '',
                  style: GoogleFonts.montserrat(
                    fontSize: 13,
                    color: colorScheme.inversePrimary.withOpacity(0.5),
                  ),
                ),

                const SizedBox(height: 32),

                // Username section
                _SectionCard(
                  colorScheme: colorScheme,
                  title: "Username",
                  icon: Icons.badge_outlined,
                  child: _editingUsername
                      ? Column(
                          children: [
                            MyTextfield(
                              controller: _usernameController,
                              hintText: "New username",
                              isObscured: false,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextButton(
                                    onPressed: () =>
                                        setState(() => _editingUsername = false),
                                    child: Text("Cancel",
                                        style: GoogleFonts.montserrat()),
                                  ),
                                ),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: _saveUsername,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          colorScheme.inversePrimary,
                                      foregroundColor: colorScheme.surface,
                                    ),
                                    child: Text("Save",
                                        style: GoogleFonts.montserrat(
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              user?.username ?? '-',
                              style: GoogleFonts.montserrat(
                                color: colorScheme.inversePrimary,
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.edit_outlined,
                                  color: colorScheme.inversePrimary, size: 18),
                              onPressed: () =>
                                  setState(() => _editingUsername = true),
                            ),
                          ],
                        ),
                ),

                const SizedBox(height: 16),

                // Address section
                _SectionCard(
                  colorScheme: colorScheme,
                  title: "Delivery Address",
                  icon: Icons.location_on_outlined,
                  child: _editingAddress
                      ? Column(
                          children: [
                            MyTextfield(
                              controller: _addressController,
                              hintText: "Enter your address",
                              isObscured: false,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextButton(
                                    onPressed: () =>
                                        setState(() => _editingAddress = false),
                                    child: Text("Cancel",
                                        style: GoogleFonts.montserrat()),
                                  ),
                                ),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: _saveAddress,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          colorScheme.inversePrimary,
                                      foregroundColor: colorScheme.surface,
                                    ),
                                    child: Text("Save",
                                        style: GoogleFonts.montserrat(
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                (user?.address ?? '').isEmpty
                                    ? 'Not set'
                                    : user?.address ?? 'Not set',
                                style: GoogleFonts.montserrat(
                                  color: colorScheme.inversePrimary,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.edit_outlined,
                                  color: colorScheme.inversePrimary, size: 18),
                              onPressed: () =>
                                  setState(() => _editingAddress = true),
                            ),
                          ],
                        ),
                ),

                const SizedBox(height: 16),

                // Member since
                _SectionCard(
                  colorScheme: colorScheme,
                  title: "Member Since",
                  icon: Icons.calendar_today_outlined,
                  child: Text(
                    _formatDate(user?.createdAt ?? ''),
                    style: GoogleFonts.montserrat(
                        color: colorScheme.inversePrimary),
                  ),
                ),

                const SizedBox(height: 32),

                // Logout
                MyButton(
                  buttonText: "Logout",
                  onTap: () {
                    context.read<AuthProvider>().logout();
                    context.go('/login');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatDate(String isoString) {
    try {
      final dt = DateTime.parse(isoString);
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return "${dt.day} ${months[dt.month - 1]} ${dt.year}";
    } catch (_) {
      return isoString;
    }
  }
}

class _SectionCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.colorScheme,
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.tertiary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: colorScheme.inversePrimary.withOpacity(0.5)),
              const SizedBox(width: 6),
              Text(
                title,
                style: GoogleFonts.montserrat(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.inversePrimary.withOpacity(0.5),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
