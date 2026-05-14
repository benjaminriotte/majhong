class PlayerProfile {
  const PlayerProfile({
    required this.bestScore,
    required this.gamesPlayed,
    required this.gamesWon,
    required this.bestStreak,
    required this.currentStreak,
    required this.playerLevel,
    required this.league,
    required this.averageScore,
    required this.averageTime,
    required this.averagePrecision,
    required this.arenaStars,
    required this.arenaBestTimes,
    required this.arenaBestScores,
  });

  factory PlayerProfile.initial() => const PlayerProfile(
    bestScore: 0,
    gamesPlayed: 0,
    gamesWon: 0,
    bestStreak: 0,
    currentStreak: 0,
    playerLevel: 1,
    league: 'Bronze',
    averageScore: 0,
    averageTime: 0,
    averagePrecision: 0,
    arenaStars: <String, int>{},
    arenaBestTimes: <String, int>{},
    arenaBestScores: <String, int>{},
  );

  final int bestScore;
  final int gamesPlayed;
  final int gamesWon;
  final int bestStreak;
  final int currentStreak;
  final int playerLevel;
  final String league;
  final double averageScore;
  final double averageTime;
  final double averagePrecision;
  final Map<String, int> arenaStars;
  final Map<String, int> arenaBestTimes;
  final Map<String, int> arenaBestScores;

  double get winRate => gamesPlayed == 0 ? 0 : gamesWon / gamesPlayed;

  PlayerProfile copyWith({
    int? bestScore,
    int? gamesPlayed,
    int? gamesWon,
    int? bestStreak,
    int? currentStreak,
    int? playerLevel,
    String? league,
    double? averageScore,
    double? averageTime,
    double? averagePrecision,
    Map<String, int>? arenaStars,
    Map<String, int>? arenaBestTimes,
    Map<String, int>? arenaBestScores,
  }) {
    return PlayerProfile(
      bestScore: bestScore ?? this.bestScore,
      gamesPlayed: gamesPlayed ?? this.gamesPlayed,
      gamesWon: gamesWon ?? this.gamesWon,
      bestStreak: bestStreak ?? this.bestStreak,
      currentStreak: currentStreak ?? this.currentStreak,
      playerLevel: playerLevel ?? this.playerLevel,
      league: league ?? this.league,
      averageScore: averageScore ?? this.averageScore,
      averageTime: averageTime ?? this.averageTime,
      averagePrecision: averagePrecision ?? this.averagePrecision,
      arenaStars: arenaStars ?? this.arenaStars,
      arenaBestTimes: arenaBestTimes ?? this.arenaBestTimes,
      arenaBestScores: arenaBestScores ?? this.arenaBestScores,
    );
  }
}
