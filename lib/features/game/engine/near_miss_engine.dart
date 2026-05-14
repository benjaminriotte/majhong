import 'dart:math';

import 'difficulty_manager.dart';

class NearMissState {
  const NearMissState({
    required this.nearMissIntensity,
    required this.comebackChance,
    required this.finalTensionBoost,
    required this.aiPressureLevel,
    required this.targetGhostLead,
  });

  final double nearMissIntensity;
  final double comebackChance;
  final double finalTensionBoost;
  final double aiPressureLevel;
  final double targetGhostLead;
}

class NearMissEngine {
  NearMissEngine({Random? random}) : _random = random ?? Random();

  final Random _random;

  NearMissState createScenario(DifficultySnapshot snapshot) {
    final leadBias = (_random.nextDouble() - 0.5) * 0.12;
    return NearMissState(
      nearMissIntensity: snapshot.nearMissIntensity,
      comebackChance: snapshot.comebackChance,
      finalTensionBoost: snapshot.finalTensionBoost,
      aiPressureLevel: snapshot.aiPressureLevel,
      targetGhostLead: leadBias,
    );
  }
}
