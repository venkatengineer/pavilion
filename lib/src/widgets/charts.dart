import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AnimatedLineChart extends StatelessWidget {
  const AnimatedLineChart({super.key, required this.values});

  final List<double> values;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeOutCubic,
      builder: (context, progress, child) => CustomPaint(
        painter: _LineChartPainter(values, progress),
        size: const Size(double.infinity, 170),
      ),
    );
  }
}

class AnimatedBarChart extends StatelessWidget {
  const AnimatedBarChart({super.key, required this.values});

  final List<int> values;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 950),
      curve: Curves.elasticOut,
      builder: (context, progress, child) => CustomPaint(
        painter: _BarChartPainter(values, progress),
        size: const Size(double.infinity, 170),
      ),
    );
  }
}

class AnimatedPieChart extends StatelessWidget {
  const AnimatedPieChart({super.key, required this.values});

  final List<int> values;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOutBack,
      builder: (context, progress, child) => CustomPaint(
        painter: _PieChartPainter(values, progress),
        size: const Size(double.infinity, 150),
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  _LineChartPainter(this.values, this.progress);

  final List<double> values;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = AppTheme.ink.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (var i = 1; i <= 3; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final minValue = values.reduce(math.min);
    final maxValue = values.reduce(math.max);
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i * size.width / (values.length - 1);
      final normalized = (values[i] - minValue) / (maxValue - minValue + 0.01);
      final y = size.height - normalized * size.height * 0.78 - 14;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final metric = path.computeMetrics().first;
    final visible = metric.extractPath(0, metric.length * progress);
    canvas.drawPath(
      visible,
      Paint()
        ..color = AppTheme.grass
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _BarChartPainter extends CustomPainter {
  _BarChartPainter(this.values, this.progress);

  final List<int> values;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final maxValue = values.reduce(math.max).toDouble();
    final width = size.width / (values.length * 1.7);
    for (var i = 0; i < values.length; i++) {
      final height = (values[i] / maxValue) * size.height * 0.82 * progress;
      final left = i * size.width / values.length + width * 0.35;
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(left, size.height - height, width, height),
        const Radius.circular(7),
      );
      canvas.drawRRect(
        rect,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [AppTheme.grass, AppTheme.lime],
          ).createShader(rect.outerRect),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BarChartPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _PieChartPainter extends CustomPainter {
  _PieChartPainter(this.values, this.progress);

  final List<int> values;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold<int>(0, (sum, value) => sum + value);
    final radius = math.min(size.width, size.height) / 2;
    final center = Offset(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);
    final colors = [AppTheme.lime, AppTheme.grass, AppTheme.amber];
    var start = -math.pi / 2;
    for (var i = 0; i < values.length; i++) {
      final sweep = values[i] / total * math.pi * 2 * progress;
      canvas.drawArc(
        rect,
        start,
        sweep,
        true,
        Paint()..color = colors[i % colors.length],
      );
      start += values[i] / total * math.pi * 2;
    }
    canvas.drawCircle(center, radius * 0.48, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _PieChartPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
