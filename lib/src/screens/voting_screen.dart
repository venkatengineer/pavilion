import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_count.dart';
import '../widgets/scoreboard_card.dart';
import '../widgets/stadium_background.dart';

class VotingScreen extends StatefulWidget {
  const VotingScreen({super.key, required this.match});

  final CricketMatch match;

  @override
  State<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends State<VotingScreen> {
  late final List<int> _votes;
  late final List<double> _ratings;
  late final List<int?> _selectedRatings;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _votes = widget.match.players.map((player) => player.votes).toList();
    _ratings = widget.match.players.map((player) => player.rating).toList();
    _selectedRatings = List<int?>.filled(widget.match.players.length, null);
    _timer = Timer.periodic(const Duration(milliseconds: 1800), (_) {
      if (!mounted) return;
      setState(() {
        for (var i = 0; i < _votes.length; i++) {
          _votes[i] += 12 + math.Random().nextInt(42);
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
    return Scaffold(
      body: StadiumBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          children: [
            Row(
              children: [
                IconButton.filled(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Audience Vote',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ScoreboardCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.match.teamA} vs ${widget.match.teamB}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.match.score,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < widget.match.players.length; i++) ...[
              _PlayerVotePanel(
                player: widget.match.players[i],
                votes: _votes[i],
                rating: _ratings[i],
                selectedRating: _selectedRatings[i],
                onRatingSelected: (rating) =>
                    setState(() => _selectedRatings[i] = rating),
                onRegisterVote: () => _registerVote(i),
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  void _registerVote(int index) {
    final selected = _selectedRatings[index];
    if (selected == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Select a rating first')));
      return;
    }

    setState(() {
      _ratings[index] = selected.toDouble();
      _votes[index] += 1;
      _selectedRatings[index] = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Vote registered: $selected/10'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class _PlayerVotePanel extends StatelessWidget {
  const _PlayerVotePanel({
    required this.player,
    required this.votes,
    required this.rating,
    required this.selectedRating,
    required this.onRatingSelected,
    required this.onRegisterVote,
  });

  final Player player;
  final int votes;
  final double rating;
  final int? selectedRating;
  final ValueChanged<int> onRatingSelected;
  final VoidCallback onRegisterVote;

  @override
  Widget build(BuildContext context) {
    return ScoreboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppTheme.lime,
                child: Text(
                  player.name.characters.first,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      player.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      '${player.role} - ${player.team}',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.74),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedCount(
                value: votes,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            selectedRating == null
                ? 'Choose your rating'
                : 'Selected rating: $selectedRating/10',
            style: const TextStyle(
              color: AppTheme.lime,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(10, (index) {
              final value = index + 1;
              final selected = selectedRating == value;
              return ChoiceChip(
                selected: selected,
                label: Text('$value'),
                onSelected: (_) => onRatingSelected(value),
                selectedColor: AppTheme.lime,
                backgroundColor: Colors.black,
                side: BorderSide(
                  color: selected
                      ? AppTheme.lime
                      : AppTheme.lime.withValues(alpha: 0.42),
                ),
                labelStyle: TextStyle(
                  color: selected ? AppTheme.ink : Colors.white,
                  fontWeight: FontWeight.w900,
                ),
                showCheckmark: false,
              );
            }),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Text(
                rating.toStringAsFixed(1),
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium?.copyWith(color: AppTheme.lime),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    minHeight: 10,
                    value: rating / 10,
                    color: AppTheme.lime,
                    backgroundColor: Colors.white.withValues(alpha: 0.16),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onRegisterVote,
              icon: const Icon(Icons.how_to_vote),
              label: const Text('Register Vote'),
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.lime,
                foregroundColor: AppTheme.ink,
                textStyle: const TextStyle(fontWeight: FontWeight.w900),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
