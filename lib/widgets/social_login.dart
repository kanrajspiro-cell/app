import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class SocialLogin extends StatelessWidget {
  final bool isRegister;

  const SocialLogin({
    super.key,
    this.isRegister = false,
  });

  void _authenticate(BuildContext context, String provider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$provider authentication is not connected.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _socialButton(
    BuildContext context,
    String label,
    Widget logo,
  ) {
    return Expanded(
      child: SizedBox(
        height: 54,
        child: OutlinedButton(
          onPressed: () => _authenticate(context, label),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.dark,
            side: const BorderSide(color: AppColors.border),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              logo,
              const SizedBox(width: 10),
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                isRegister
                    ? 'Or sign up with'
                    : 'Or continue with',
                style: const TextStyle(
                  color: AppColors.grey,
                  fontSize: 13,
                ),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),

        const SizedBox(height: 20),

        Row(
          children: [
            _socialButton(
              context,
              'Google',
              const Text(
                'G',
                style: TextStyle(
                  color: Color(0xFF4285F4),
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),

            const SizedBox(width: 14),

            _socialButton(
              context,
              'Apple',
              const Icon(
                Icons.apple,
                color: AppColors.dark,
                size: 27,
              ),
            ),
          ],
        ),
      ],
    );
  }
}////