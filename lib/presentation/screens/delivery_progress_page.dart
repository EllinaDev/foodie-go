import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class DeliveryProgressPage extends StatefulWidget {
  const DeliveryProgressPage({super.key});

  @override
  State<DeliveryProgressPage> createState() => _DeliveryProgressPageState();
}

class _DeliveryProgressPageState extends State<DeliveryProgressPage>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;
  int _currentStep = 0;
  bool _done = false;

  final List<Map<String, dynamic>> _steps = [
    {'icon': Icons.receipt_long_rounded, 'label': 'Order Confirmed'},
    {'icon': Icons.local_fire_department_rounded, 'label': 'Preparing Food'},
    {'icon': Icons.delivery_dining_rounded, 'label': 'Out for Delivery'},
    {'icon': Icons.check_circle_rounded, 'label': 'Delivered!'},
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _progressSteps();
  }

  void _progressSteps() async {
    for (int i = 0; i < _steps.length; i++) {
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() => _currentStep = i);
      }
    }
    if (mounted) {
      setState(() => _done = true);
      _pulseController.stop();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.tertiary,
        foregroundColor: colorScheme.inversePrimary,
        title: Text("Delivery Progress", style: GoogleFonts.montserrat()),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 24),

            // Animated icon
            ScaleTransition(
              scale: _done
                  ? const AlwaysStoppedAnimation(1.0)
                  : _pulseAnim,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: colorScheme.inversePrimary.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _steps[_currentStep]['icon'] as IconData,
                  size: 52,
                  color: colorScheme.inversePrimary,
                ),
              ),
            ),

            const SizedBox(height: 20),
            Text(
              _steps[_currentStep]['label'] as String,
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: colorScheme.inversePrimary,
              ),
            ),

            const SizedBox(height: 48),

            // Steps list
            ...List.generate(_steps.length, (i) {
              final completed = i <= _currentStep;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: completed
                            ? colorScheme.inversePrimary
                            : colorScheme.tertiary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        completed ? Icons.check : Icons.circle_outlined,
                        size: 18,
                        color: completed
                            ? colorScheme.surface
                            : colorScheme.inversePrimary.withOpacity(0.3),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      _steps[i]['label'] as String,
                      style: GoogleFonts.montserrat(
                        fontWeight: completed
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: completed
                            ? colorScheme.inversePrimary
                            : colorScheme.inversePrimary.withOpacity(0.4),
                      ),
                    ),
                  ],
                ),
              );
            }),

            const Spacer(),

            if (_done)
              Column(
                children: [
                  Text(
                    "Enjoy your meal! 🍽️",
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: colorScheme.inversePrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.go('/home'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.inversePrimary,
                        foregroundColor: colorScheme.surface,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Back to Home",
                        style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
