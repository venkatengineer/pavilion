import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        final logoOpacity = Curves.easeOut.transform(
          ((t - 0.42) / 0.5).clamp(0, 1),
        );
        return Scaffold(
          backgroundColor: AppTheme.ink,
          body: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _BroadcastIntroPainter(t)),
              ),
              Transform.rotate(
                angle: t * math.pi * 5,
                child: Transform.scale(
                  scale:
                      0.8 +
                      Curves.easeOutBack.transform(t.clamp(0, 0.8) / 0.8) *
                          0.45,
                  child: CustomPaint(
                    painter: _CricketBallPainter(),
                    size: const Size(112, 112),
                  ),
                ),
              ),
              Positioned(
                bottom: 150,
                child: Opacity(
                  opacity: logoOpacity,
                  child: Transform.translate(
                    offset: Offset(0, (1 - logoOpacity) * 24),
                    child: Column(
                      children: [
                        Text(
                          'Pavillion',
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontSize: 46,
                                letterSpacing: 0,
                                shadows: const [
                                  Shadow(color: AppTheme.lime, blurRadius: 24),
                                ],
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'LIVE CROWD RATINGS',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppTheme.lime,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BroadcastIntroPainter extends CustomPainter {
  _BroadcastIntroPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF050704), Color(0xFF17220F)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    final lightPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppTheme.lime.withValues(alpha: 0.7 * progress),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: size.width));
    for (final x in [size.width * 0.15, size.width * 0.5, size.width * 0.85]) {
      canvas.save();
      canvas.translate(x, 80);
      canvas.rotate((x / size.width - 0.5) * 0.9);
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: 130, height: 520),
        lightPaint,
      );
      canvas.restore();
    }

    final crowd = Paint()..color = Colors.white.withValues(alpha: 0.16);
    for (double x = 0; x < size.width; x += 10) {
      final wave = math.sin(progress * math.pi * 8 + x * 0.08) * 8;
      canvas.drawCircle(Offset(x, size.height - 72 + wave), 2.4, crowd);
    }

    final ring = Paint()
      ..color = AppTheme.lime.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.52),
        width: size.width * (0.45 + progress * 1.4),
        height: 120 + progress * 180,
      ),
      ring,
    );
  }

  @override
  bool shouldRepaint(covariant _BroadcastIntroPainter oldDelegate) => true;
}

class _CricketBallPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.4, -0.55),
          colors: [Color(0xFFFF6A4A), Color(0xFFB81319), Color(0xFF65070A)],
        ).createShader(Offset.zero & size),
    );
    final seam = Paint()
      ..color = Colors.white.withValues(alpha: 0.86)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius * 0.62),
      -1.2,
      2.4,
      false,
      seam,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius * 0.62),
      2.0,
      2.4,
      false,
      seam,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
