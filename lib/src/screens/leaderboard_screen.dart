import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_count.dart';
import '../widgets/scoreboard_card.dart';
import '../widgets/stadium_background.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key, required this.players});

  final List<Player> players;

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  late final List<int> _votes;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _votes = widget.players.map((player) => player.votes).toList();
    _timer = Timer.periodic(const Duration(milliseconds: 1600), (_) {
      setState(() {
        for (var i = 0; i < _votes.length; i++) {
          _votes[i] += math.Random().nextInt(35);
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rows = List.generate(widget.players.length, (index) {
      return (player: widget.players[index], votes: _votes[index]);
    })..sort((a, b) => b.player.rating.compareTo(a.player.rating));

    final trending = List.of(widget.players)
      ..sort((a, b) => b.trend.compareTo(a.trend));

    return StadiumBackground(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
        children: [
          Text(
            'Leaderboard',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Top rated players and crowd momentum.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          for (var i = 0; i < rows.length; i++) ...[
            ScoreboardCard(
              child: Row(
                children: [
                  Text(
                    '#${i + 1}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: i == 0 ? AppTheme.grass : AppTheme.ink,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rows[i].player.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(rows[i].player.role),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        rows[i].player.rating.toStringAsFixed(1),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      AnimatedCount(value: rows[i].votes, suffix: ' votes'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          Text('Trending', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          SizedBox(
            height: 132,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: trending.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final player = trending[index];
                return SizedBox(
                  width: 188,
                  child: ScoreboardCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.local_fire_department,
                          color: AppTheme.amber,
                        ),
                        const Spacer(),
                        Text(
                          player.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '+${player.trend}% votes',
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
