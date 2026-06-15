import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/presentation/components/my_button.dart';
import 'package:food_delivery_app/presentation/components/my_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final auth = context.read<AuthProvider>();
    auth.clearError();

    final success = await auth.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    if (success && mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Icon(
                  Icons.food_bank_rounded,
                  size: 80,
                  color: colorScheme.inversePrimary,
                ),
                const SizedBox(height: 12),
                Text(
                  "FoodieGo",
                  style: GoogleFonts.montserrat(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.inversePrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Sign in to continue",
                  style: GoogleFonts.montserrat(
                    fontSize: 14,
                    color: colorScheme.inversePrimary.withOpacity(0.5),
                  ),
                ),
                const SizedBox(height: 32),

                // Email
                MyTextfield(
                  controller: _emailController,
                  hintText: "E-Mail",
                  isObscured: false,
                ),
                const SizedBox(height: 12),

                // Password
                MyTextfield(
                  controller: _passwordController,
                  hintText: "Password",
                  isObscured: true,
                ),
                const SizedBox(height: 8),

                // Error
                Consumer<AuthProvider>(
                  builder: (context, auth, _) {
                    if (auth.error == null) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        auth.error!,
                        style: GoogleFonts.montserrat(
                          color: Colors.redAccent,
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 8),

                // Sign In button
                Consumer<AuthProvider>(
                  builder: (context, auth, _) => MyButton(
                    buttonText: auth.isLoading ? "Signing in..." : "Sign In",
                    onTap: auth.isLoading ? null : _signIn,
                  ),
                ),
                const SizedBox(height: 16),

                // Register link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Not a member?",
                      style: GoogleFonts.montserrat(
                        color: colorScheme.inversePrimary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () => context.go('/register'),
                      child: Text(
                        "Register now!",
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.inversePrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
