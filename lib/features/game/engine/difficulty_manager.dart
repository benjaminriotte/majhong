import '../../progression/models/player_profile.dart';

class DifficultySnapshot {
  const DifficultySnapshot({
    required this.baseDifficulty,
    required this.nearMissIntensity,
    required this.comebackChance,
    required this.finalTensionBoost,
    required this.aiPressureLevel,
  });

  final double baseDifficulty;
  final double nearMissIntensity;
  final double comebackChance;
  final double finalTensionBoost;
  final double aiPressureLevel;
}

class DifficultyManager {
  DifficultySnapshot calibrate(PlayerProfile profile) {
    final profileFactor =
        ((profile.averageScore / 3200) +
                profile.winRate +
                (profile.bestStreak / 20))
            .clamp(0.0, 1.3);
    final difficulty = (0.72 + (profileFactor * 0.48)).clamp(0.72, 1.25);

    return DifficultySnapshot(
      baseDifficulty: difficulty,
      nearMissIntensity: (0.44 + profileFactor * 0.22).clamp(0.4, 0.7),
      comebackChance: (0.46 - profileFactor * 0.08).clamp(0.24, 0.5),
      finalTensionBoost: (0.18 + profileFactor * 0.12).clamp(0.16, 0.34),
      aiPressureLevel: (0.64 + profileFactor * 0.28).clamp(0.6, 0.92),
    );
  }
}
