import 'package:flutter/material.dart';

import '../models.dart';
import '../theme/app_theme.dart';
import '../widgets/charts.dart';
import '../widgets/scoreboard_card.dart';
import '../widgets/stadium_background.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({
    super.key,
    required this.players,
    required this.matches,
  });

  final List<Player> players;
  final List<CricketMatch> matches;

  @override
  Widget build(BuildContext context) {
    final popularities = matches.map((match) => match.popularity).toList();
    final votes = players.take(3).map((player) => player.votes).toList();

    return StadiumBackground(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
        children: [
          Text('Analytics', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(
            'Live rating movement, match buzz, and vote share.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          _ChartPanel(
            title: 'Player ratings over time',
            icon: Icons.show_chart,
            child: AnimatedLineChart(values: players.first.ratingHistory),
          ),
          const SizedBox(height: 14),
          _ChartPanel(
            title: 'Match popularity',
            icon: Icons.bar_chart,
            child: AnimatedBarChart(values: popularities),
          ),
          const SizedBox(height: 14),
          _ChartPanel(
            title: 'Top vote share',
            icon: Icons.pie_chart,
            child: AnimatedPieChart(values: votes),
          ),
          const SizedBox(height: 14),
          if (players.isEmpty)
            const _EmptyState()
          else
            ScoreboardCard(
              child: Row(
                children: [
                  const Icon(Icons.bolt, color: AppTheme.grass),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${players.first.name} is leading the crowd index.',
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ChartPanel extends StatelessWidget {
  const _ChartPanel({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ScoreboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.grass),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(height: 170, width: double.infinity, child: child),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return ScoreboardCard(
      child: Column(
        children: [
          CustomPaint(size: const Size(120, 90), painter: _EmptyPainter()),
          const SizedBox(height: 8),
          const Text(
            'No innings data yet',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

class _EmptyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bat = Paint()..color = AppTheme.ink;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(46, 12, 18, 68),
        const Radius.circular(8),
      ),
      bat,
    );
    canvas.drawCircle(
      Offset(size.width * 0.68, size.height * 0.42),
      18,
      Paint()..color = AppTheme.lime,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
