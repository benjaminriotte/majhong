class ComboManager {
  int combo = 0;
  int bestCombo = 0;

  void registerMatch() {
    combo++;
    if (combo > bestCombo) {
      bestCombo = combo;
    }
  }

  void registerMiss() {
    combo = 0;
  }

  void decay() {
    if (combo > 0) {
      combo--;
    }
  }
}
