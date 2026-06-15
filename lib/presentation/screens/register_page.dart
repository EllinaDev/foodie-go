import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/auth_provider.dart';
import 'package:food_delivery_app/presentation/components/my_button.dart';
import 'package:food_delivery_app/presentation/components/my_textfield.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (_passwordController.text != _confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    final auth = context.read<AuthProvider>();
    auth.clearError();

    final success = await auth.register(
      _usernameController.text.trim(),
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
                Icon(
                  Icons.food_bank_rounded,
                  size: 64,
                  color: colorScheme.inversePrimary,
                ),
                const SizedBox(height: 12),
                Text(
                  "Create Account",
                  style: GoogleFonts.montserrat(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.inversePrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Join FoodieGo today",
                  style: GoogleFonts.montserrat(
                    fontSize: 14,
                    color: colorScheme.inversePrimary.withOpacity(0.5),
                  ),
                ),
                const SizedBox(height: 32),

                MyTextfield(
                  controller: _usernameController,
                  hintText: "Username",
                  isObscured: false,
                ),
                const SizedBox(height: 12),
                MyTextfield(
                  controller: _emailController,
                  hintText: "E-Mail",
                  isObscured: false,
                ),
                const SizedBox(height: 12),
                MyTextfield(
                  controller: _passwordController,
                  hintText: "Password",
                  isObscured: true,
                ),
                const SizedBox(height: 12),
                MyTextfield(
                  controller: _confirmController,
                  hintText: "Confirm Password",
                  isObscured: true,
                ),
                const SizedBox(height: 8),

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
                Consumer<AuthProvider>(
                  builder: (context, auth, _) => MyButton(
                    buttonText:
                        auth.isLoading ? "Creating account..." : "Register",
                    onTap: auth.isLoading ? null : _register,
                  ),
                ),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already a member?",
                      style: GoogleFonts.montserrat(
                        color: colorScheme.inversePrimary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () => context.go('/login'),
                      child: Text(
                        "Login",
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
