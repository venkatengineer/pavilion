import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ScoreboardCard extends StatefulWidget {
  const ScoreboardCard({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<ScoreboardCard> createState() => _ScoreboardCardState();
}

class _ScoreboardCardState extends State<ScoreboardCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final card = AnimatedScale(
      scale: _pressed ? 0.975 : 1,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppTheme.ink,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppTheme.lime.withValues(alpha: 0.58)),
          boxShadow: [
            BoxShadow(
              color: AppTheme.lime.withValues(alpha: _pressed ? 0.24 : 0.1),
              blurRadius: _pressed ? 24 : 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: _PanelPainter())),
              Padding(
                padding: const EdgeInsets.all(16),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(color: Colors.white),
                  child: IconTheme.merge(
                    data: const IconThemeData(color: AppTheme.lime),
                    child: widget.child,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.onTap == null) {
      return card;
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: card,
    );
  }
}

class _PanelPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stripe = Paint()..color = AppTheme.lime.withValues(alpha: 0.12);
    for (double y = 0; y < size.height; y += 18) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 1), stripe);
    }
    final edge = Paint()..color = Colors.black.withValues(alpha: 0.95);
    canvas.drawRect(Rect.fromLTWH(0, 0, 5, size.height), edge);
    final glow = Paint()..color = AppTheme.lime.withValues(alpha: 0.9);
    canvas.drawRect(Rect.fromLTWH(5, 0, 3, size.height), glow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
