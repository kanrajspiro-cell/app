import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';

import '../../widgets/delivr_logo.dart';
import '../../widgets/auth_field.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/social_login.dart';
import '../../widgets/entrance_animation.dart';

import '../login/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _acceptedTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the Terms & Privacy Policy.'),
          behavior: SnackBarBehavior.floating,
        ),
      );

      return;
    }

    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration form validated successfully.'),
        backgroundColor: AppColors.charcoal,
        behavior: SnackBarBehavior.floating,
      ),
    );

    // Connect registration API here.
  }

  Widget _termsCheckbox() {
    return Semantics(
      checked: _acceptedTerms,
      label: 'Accept Terms and Privacy Policy',
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          setState(() {
            _acceptedTerms = !_acceptedTerms;
          });
        },
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutBack,
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: _acceptedTerms
                    ? AppColors.primary
                    : AppColors.cream,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: _acceptedTerms
                      ? AppColors.primary
                      : AppColors.grey,
                ),
              ),
              child: AnimatedScale(
                scale: _acceptedTerms ? 1 : 0,
                duration: const Duration(milliseconds: 250),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.white,
                  size: 19,
                ),
              ),
            ),

            const SizedBox(width: 12),

            const Expanded(
              child: Text.rich(
                TextSpan(
                  text: 'I agree to the ',
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 13,
                  ),
                  children: [
                    TextSpan(
                      text: 'Terms & Privacy Policy',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BackButton(color: AppColors.dark),
                    DelivrLogo(size: 48),
                  ],
                ),

                const SizedBox(height: 24),

                const Text(
                  'Create Account',
                  style: TextStyle(
                    color: AppColors.dark,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Your next delivery starts here.',
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 28),

                // Full name
                EntranceAnimation(
                  delay: 0,
                  child: AuthField(
                    label: 'Full Name',
                    hint: 'Enter your full name',
                    icon: Icons.person_outline_rounded,
                    controller: _nameController,
                    validator: (value) {
                      if ((value ?? '').trim().length < 2) {
                        return 'Enter your full name';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // Email
                EntranceAnimation(
                  delay: 1,
                  child: AuthField(
                    label: 'Email Address',
                    hint: 'example@gmail.com',
                    icon: Icons.mail_outline_rounded,
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      final email = value?.trim() ?? '';

                      if (!RegExp(
                        r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                      ).hasMatch(email)) {
                        return 'Enter a valid email address';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // Phone
                EntranceAnimation(
                  delay: 2,
                  child: AuthField(
                    label: 'Phone Number',
                    hint: '+91 98765 43210',
                    icon: Icons.phone_outlined,
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      final phone = (value ?? '').replaceAll(' ', '');

                      if (!RegExp(
                        r'^\+?[0-9]{10,15}$',
                      ).hasMatch(phone)) {
                        return 'Enter a valid phone number';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // Password
                EntranceAnimation(
                  delay: 3,
                  child: AuthField(
                    label: 'Password',
                    hint: 'Create a strong password',
                    icon: Icons.lock_outline_rounded,
                    controller: _passwordController,
                    isPassword: true,
                    validator: (value) {
                      if ((value ?? '').length < 8) {
                        return 'Use at least 8 characters';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 20),

                EntranceAnimation(
                  delay: 4,
                  child: _termsCheckbox(),
                ),

                const SizedBox(height: 25),

                EntranceAnimation(
                  delay: 5,
                  child: PrimaryButton(
                    label: 'Get started',
                    onPressed: _register,
                  ),
                ),

                const SizedBox(height: 25),

                const EntranceAnimation(
                  delay: 6,
                  child: SocialLogin(isRegister: true),
                ),

                const SizedBox(height: 25),

                Center(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text('Already have an account?'),

                      TextButton(
                        onPressed: () {
                          AppRoutes.push(
                            context,
                            const LoginScreen(),
                            replace: true,
                          );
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}