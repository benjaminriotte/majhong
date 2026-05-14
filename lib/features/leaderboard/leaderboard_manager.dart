import '../game/models/game_session_model.dart';

class LeaderboardSnapshot {
  const LeaderboardSnapshot({
    required this.percentile,
    required this.rank,
    required this.averageScore,
    required this.league,
  });

  final int percentile;
  final int rank;
  final int averageScore;
  final String league;
}

class FakeLeaderboardManager {
  LeaderboardSnapshot evaluate({
    required int score,
    required double precision,
    required int gamesPlayed,
  }) {
    final composite = score + (precision * 900).round() + (gamesPlayed * 8);
    final percentile = composite.clamp(35, 98);
    final rank = 5000 - percentile * 37;
    final averageScore = 1840 + (gamesPlayed * 16);

    return LeaderboardSnapshot(
      percentile: percentile,
      rank: rank,
      averageScore: averageScore,
      league: _leagueForPercentile(percentile),
    );
  }

  String _leagueForPercentile(int percentile) {
    if (percentile >= 95) {
      return 'Maitre';
    }
    if (percentile >= 88) {
      return 'Diamant';
    }
    if (percentile >= 76) {
      return 'Or';
    }
    if (percentile >= 60) {
      return 'Argent';
    }
    return 'Bronze';
  }

  List<String> nearbyScores(GameSessionModel session) {
    return [
      'Palier suivant ${session.score + 120}',
      'Moyenne locale ${session.score - 40}',
      'Rythme solide ${session.score + 18}',
    ];
  }
}
