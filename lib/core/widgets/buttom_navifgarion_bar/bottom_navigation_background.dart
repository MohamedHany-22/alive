import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class BottomNavigationBackground extends StatelessWidget {
  const BottomNavigationBackground({
    super.key,
    this.height = 95,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: const _BottomNavigationPainter(),
      ),
    );
  }
}

class _BottomNavigationPainter extends CustomPainter {
  const _BottomNavigationPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const double topRadius = 34;
    const double notchRadius = 52;

    final centerX = size.width / 2;

    final path = Path();

    path.moveTo(0, topRadius);

    path.quadraticBezierTo(
      0,
      0,
      topRadius,
      0,
    );

    path.lineTo(centerX - notchRadius - 26, 0);

    path.cubicTo(
      centerX - notchRadius + 8,
      0,
      centerX - notchRadius + 6,
      46,
      centerX,
      46,
    );

    path.cubicTo(
      centerX + notchRadius - 6,
      46,
      centerX + notchRadius - 8,
      0,
      centerX + notchRadius + 26,
      0,
    );

    path.lineTo(size.width - topRadius, 0);

    path.quadraticBezierTo(
      size.width,
      0,
      size.width,
      topRadius,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    /// Shadow
    canvas.drawShadow(
      path,
      Colors.black.withValues(alpha: .12),
      24,
      true,
    );

    /// Main Gradient
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xffBDF51B),
          Color(0xff5ED21A),
          Color(0xff19B82E),
        ],
        stops: [
          0,
          .55,
          1,
        ],
      ).createShader(
        Offset.zero & size,
      );

    canvas.drawPath(path, paint);

    /// Left Highlight
    final leftPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: .22),
          Colors.white.withValues(alpha: 0),
        ],
      ).createShader(
        Rect.fromLTWH(
          0,
          0,
          size.width * .45,
          size.height,
        ),
      );

    final leftPath = Path();

    leftPath.moveTo(0, size.height);

    leftPath.quadraticBezierTo(
      size.width * .08,
      size.height * .40,
      size.width * .40,
      0,
    );

    leftPath.lineTo(0, 0);
    leftPath.close();

    canvas.drawPath(leftPath, leftPaint);

    /// Center Glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withValues(alpha: .45),
          Colors.white.withValues(alpha: .12),
          Colors.white.withValues(alpha: 0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(centerX, 18),
          radius: 90,
        ),
      );

    canvas.drawCircle(
      Offset(centerX, 18),
      90,
      glowPaint,
    );

    /// Top Shine
    final shinePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: .18),
          Colors.white.withValues(alpha: 0),
        ],
      ).createShader(
        Rect.fromLTWH(
          0,
          0,
          size.width,
          26,
        ),
      );

    canvas.drawRect(
      Rect.fromLTWH(
        0,
        0,
        size.width,
        26,
      ),
      shinePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}