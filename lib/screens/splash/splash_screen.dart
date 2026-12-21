import 'package:flutter/material.dart';

import 'dart:math' as math;

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../widgets/delivr_logo.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/entrance_animation.dart';

import '../login/login_screen.dart';
import '../register/register_screen.dart';
import 'scooter_painter.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final AnimationController _floatController;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _logoController.dispose();
    _floatController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: math.max(0.0, constraints.maxHeight - 56),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        const SizedBox(height: 20),

                        ScaleTransition(
                          scale: CurvedAnimation(
                            parent: _logoController,
                            curve: Curves.elasticOut,
                          ),
                          child: const DelivrLogo(size: 92, isDark: true),
                        ),

                        const SizedBox(height: 20),

                        const EntranceAnimation(
                          delay: 3,
                          child: Column(
                            children: [
                              Text(
                                'DELIVR',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 48,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 6,
                                ),
                              ),

                              SizedBox(height: 8),

                              Text(
                                'Everything. Everywhere. Delivered.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Floating scooter
                    AnimatedBuilder(
                      animation: _floatController,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _floatController.value * 12),
                          child: child,
                        );
                      },
                      child: SizedBox(
                        height: 245,
                        width: double.infinity,
                        child: CustomPaint(painter: ScooterPainter()),
                      ),
                    ),

                    Column(
                      children: [
                        const EntranceAnimation(
                          delay: 4,
                          child: Text(
                            'Your world,\nat your doorstep.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 30,
                              height: 1.15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'Food, groceries and everyday essentials.\n'
                          'Delivered faster, wherever you are.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Pagination indicators
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            3,
                            (index) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: index == 0 ? 25 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: index == 0
                                    ? AppColors.primary
                                    : Colors.white24,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Pulsing button
                        AnimatedBuilder(
                          animation: _pulseController,
                          builder: (context, child) {
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(17),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(
                                      alpha:
                                          0.15 + _pulseController.value * 0.25,
                                    ),
                                    blurRadius:
                                        12 + _pulseController.value * 16,
                                  ),
                                ],
                              ),
                              child: child,
                            );
                          },
                          child: PrimaryButton(
                            label: 'Get started',
                            onPressed: () {
                              AppRoutes.push(context, const RegisterScreen());
                            },
                          ),
                        ),

                        const SizedBox(height: 18),

                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'Already have an account? ',
                              style: TextStyle(color: Colors.white60),
                            ),

                            TextButton(
                              onPressed: () {
                                AppRoutes.push(context, const LoginScreen());
                              },
                              child: const Text(
                                'Sign In',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
