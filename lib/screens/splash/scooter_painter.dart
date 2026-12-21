import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../core/constants/app_colors.dart';

class ScooterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();

    final scale = math.min(
      size.width / 340,
      size.height / 240,
    );

    canvas.translate(
      (size.width - 340 * scale) / 2,
      (size.height - 240 * scale) / 2,
    );

    canvas.scale(scale);

    final paint = Paint()..isAntiAlias = true;

    // Background
    paint.color = const Color(0xFF33251F);
    canvas.drawCircle(const Offset(180, 118), 100, paint);

    // Shadow
    paint.color = Colors.black38;
    canvas.drawOval(
      const Rect.fromLTWH(70, 207, 230, 16),
      paint,
    );

    // Speed lines
    paint
      ..color = AppColors.primary.withValues(alpha: 0.65)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      const Offset(8, 115),
      const Offset(65, 115),
      paint,
    );

    canvas.drawLine(
      const Offset(22, 135),
      const Offset(78, 135),
      paint,
    );

    canvas.drawLine(
      const Offset(4, 155),
      const Offset(55, 155),
      paint,
    );

    // Wheels
    paint.color = const Color(0xFF09090B);

    canvas.drawCircle(const Offset(112, 187), 29, paint);
    canvas.drawCircle(const Offset(262, 187), 29, paint);

    paint.color = const Color(0xFFA1A1AA);

    canvas.drawCircle(const Offset(112, 187), 16, paint);
    canvas.drawCircle(const Offset(262, 187), 16, paint);

    // Scooter body
    final body = Path()
      ..moveTo(77, 151)
      ..quadraticBezierTo(95, 128, 145, 139)
      ..lineTo(176, 177)
      ..lineTo(221, 177)
      ..lineTo(240, 116)
      ..quadraticBezierTo(268, 112, 274, 143)
      ..lineTo(263, 167)
      ..lineTo(238, 194)
      ..lineTo(114, 194)
      ..quadraticBezierTo(75, 185, 77, 151)
      ..close();

    paint.color = AppColors.primary;
    canvas.drawPath(body, paint);

    // Seat
    paint.color = AppColors.charcoal;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(111, 127, 73, 15),
        const Radius.circular(8),
      ),
      paint,
    );

    // Delivery box
    paint.color = const Color(0xFFF97316);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(64, 77, 70, 60),
        const Radius.circular(9),
      ),
      paint,
    );

    paint.color = AppColors.cream;

    canvas.drawRect(
      const Rect.fromLTWH(92, 77, 14, 60),
      paint,
    );

    // Rider legs
    paint
      ..color = const Color(0xFF52525B)
      ..strokeWidth = 19;

    canvas.drawLine(
      const Offset(171, 122),
      const Offset(207, 143),
      paint,
    );

    canvas.drawLine(
      const Offset(207, 143),
      const Offset(194, 174),
      paint,
    );

    // Rider body
    final torso = Path()
      ..moveTo(165, 62)
      ..quadraticBezierTo(185, 57, 195, 78)
      ..lineTo(202, 111)
      ..lineTo(174, 132)
      ..lineTo(145, 109)
      ..close();

    paint.color = AppColors.cream;
    canvas.drawPath(torso, paint);

    // Rider arms
    paint
      ..color = const Color(0xFFF2B48D)
      ..strokeWidth = 12;

    canvas.drawLine(
      const Offset(184, 81),
      const Offset(216, 107),
      paint,
    );

    canvas.drawLine(
      const Offset(216, 107),
      const Offset(245, 100),
      paint,
    );

    // Handlebar
    paint
      ..color = AppColors.charcoal
      ..strokeWidth = 6;

    canvas.drawLine(
      const Offset(245, 100),
      const Offset(252, 127),
      paint,
    );

    // Head
    paint.color = const Color(0xFFF2B48D);
    canvas.drawCircle(const Offset(179, 47), 21, paint);

    // Helmet
    paint.color = AppColors.primary;

    canvas.drawArc(
      const Rect.fromLTWH(154, 19, 50, 50),
      math.pi,
      math.pi * 1.12,
      true,
      paint,
    );

    // Helmet visor
    paint.color = AppColors.charcoal;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(183, 37, 24, 11),
        const Radius.circular(5),
      ),
      paint,
    );

    // Headlight
    paint.color = AppColors.cream;
    canvas.drawCircle(const Offset(268, 131), 10, paint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}