import 'package:flutter/material.dart';

import '../models.dart';
import '../theme/app_theme.dart';
import '../widgets/glow_button.dart';
import '../widgets/scoreboard_card.dart';
import '../widgets/stadium_background.dart';
import 'voting_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.matches});

  final List<CricketMatch> matches;

  @override
  Widget build(BuildContext context) {
    return StadiumBackground(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.sports_cricket, color: AppTheme.ink),
                      const SizedBox(width: 8),
                      Text(
                        'Pavillion',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Rate the live action as the stadium reacts.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.72),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const _SkeletonTicker(),
                ],
              ),
            ),
          ),
          SliverList.separated(
            itemCount: matches.length,
            separatorBuilder: (context, index) => const SizedBox(height: 14),
            itemBuilder: (context, index) {
              final match = matches[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: ScoreboardCard(
                  onTap: () => _openVoting(context, match),
                  child: _MatchCard(match: match),
                ),
              );
            },
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  void _openVoting(BuildContext context, CricketMatch match) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            VotingScreen(match: match),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position:
                Tween<Offset>(
                  begin: const Offset(1, 0.08),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ),
                ),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      ),
    );
  }
}

class _MatchCard extends StatelessWidget {
  const _MatchCard({required this.match});

  final CricketMatch match;

  @override
  Widget build(BuildContext context) {
    final live = match.status == 'Live';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: live
                    ? AppTheme.lime
                    : Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                match.status.toUpperCase(),
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  color: live ? AppTheme.ink : Colors.white,
                ),
              ),
            ),
            const Spacer(),
            const Icon(Icons.stadium, size: 18),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                match.venue,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          '${match.teamA}\nvs ${match.teamB}',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(height: 1.1),
        ),
        const SizedBox(height: 10),
        Text(match.score, style: const TextStyle(fontWeight: FontWeight.w900)),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  minHeight: 9,
                  value: match.popularity / 100,
                  color: AppTheme.grass,
                  backgroundColor: AppTheme.ink.withValues(alpha: 0.08),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '${match.popularity}% buzz',
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: GlowButton(
            label: 'Vote Now',
            icon: Icons.how_to_vote,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => VotingScreen(match: match),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SkeletonTicker extends StatefulWidget {
  const _SkeletonTicker();

  @override
  State<_SkeletonTicker> createState() => _SkeletonTickerState();
}

class _SkeletonTickerState extends State<_SkeletonTicker>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    )..repeat(reverse: true);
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
      builder: (context, child) {
        return Opacity(
          opacity: 0.45 + _controller.value * 0.35,
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.lime),
            ),
            child: const Center(
              child: Text(
                'LIVE PULSE LOADING',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ),
        );
      },
    );
  }
}
