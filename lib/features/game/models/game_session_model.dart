class GameSessionModel {
  const GameSessionModel({
    required this.modeId,
    required this.boardArenaId,
    required this.durationSeconds,
    required this.hintsUsed,
    required this.shufflesUsed,
    required this.score,
    required this.moves,
    required this.matches,
    required this.mistakes,
    required this.bestCombo,
    required this.precision,
    required this.playerCompletion,
    required this.didWin,
    required this.didClearBoard,
    required this.percentile,
    required this.league,
    required this.earnedStars,
    required this.earnedLevelLabel,
    required this.insights,
    required this.averageDecisionMs,
    required this.targetScore,
    required this.targetDelta,
    required this.missedObviousPairs,
    required this.replayMoments,
    required this.nextStep,
    required this.summaryLabel,
  });

  final String modeId;
  final String boardArenaId;
  final int durationSeconds;
  final int hintsUsed;
  final int shufflesUsed;
  final int score;
  final int moves;
  final int matches;
  final int mistakes;
  final int bestCombo;
  final double precision;
  final double playerCompletion;
  final bool didWin;
  final bool didClearBoard;
  final int percentile;
  final String league;
  final int earnedStars;
  final String earnedLevelLabel;
  final List<String> insights;
  final int averageDecisionMs;
  final int targetScore;
  final int targetDelta;
  final int missedObviousPairs;
  final List<String> replayMoments;
  final String nextStep;
  final String summaryLabel;
}
