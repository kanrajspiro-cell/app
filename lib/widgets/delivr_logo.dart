import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class DelivrLogo extends StatelessWidget {
  final double size;
  final bool isDark;

  const DelivrLogo({
    super.key,
    this.size = 80,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'delivr-logo',
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.charcoal
                : AppColors.cream,
            borderRadius: BorderRadius.circular(size * 0.28),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.shopping_bag_rounded,
                size: size * 0.75,
                color: AppColors.primary,
              ),
              Positioned(
                top: size * 0.39,
                child: Icon(
                  Icons.location_on_rounded,
                  size: size * 0.32,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}