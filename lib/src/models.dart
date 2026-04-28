class CricketMatch {
  const CricketMatch({
    required this.id,
    required this.teamA,
    required this.teamB,
    required this.status,
    required this.venue,
    required this.score,
    required this.popularity,
    required this.players,
  });

  final int id;
  final String teamA;
  final String teamB;
  final String status;
  final String venue;
  final String score;
  final int popularity;
  final List<Player> players;
}

class Player {
  const Player({
    required this.name,
    required this.team,
    required this.role,
    required this.rating,
    required this.votes,
    required this.trend,
    required this.ratingHistory,
  });

  final String name;
  final String team;
  final String role;
  final double rating;
  final int votes;
  final int trend;
  final List<double> ratingHistory;
}
