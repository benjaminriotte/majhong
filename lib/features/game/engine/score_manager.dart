class ScoreManager {
  int scoreForMatch({required int combo, required bool finalWindow}) {
    final comboBonus = combo * 18;
    final tensionBonus = finalWindow ? 35 : 0;
    return 100 + comboBonus + tensionBonus;
  }

  int penaltyForMistake() => 18;

  int targetScoreForSession({
    required int durationSeconds,
    required double difficulty,
  }) {
    return (durationSeconds * 10 * (0.82 + difficulty)).round();
  }
}
