import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class StadiumBackground extends StatelessWidget {
  const StadiumBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _StadiumTexturePainter())),
        SafeArea(child: child),
      ],
    );
  }
}

class _StadiumTexturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    paint.shader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF070A05), Color(0xFF14200B), Color(0xFFB7F532)],
      stops: [0, 0.62, 1],
    ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, paint);

    final line = Paint()
      ..color = AppTheme.lime.withValues(alpha: 0.07)
      ..strokeWidth = 1;
    for (double x = -size.width; x < size.width * 2; x += 28) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), line);
    }

    final arcPaint = Paint()
      ..color = AppTheme.lime.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.08),
        width: size.width * 1.35,
        height: 180,
      ),
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
