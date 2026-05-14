class TimerManager {
  TimerManager({required this.totalSeconds}) : remainingSeconds = totalSeconds;

  final int totalSeconds;
  int remainingSeconds;

  bool tick() {
    if (remainingSeconds == 0) {
      return true;
    }
    remainingSeconds--;
    return remainingSeconds == 0;
  }

  double get progress => remainingSeconds / totalSeconds;

  bool get isFinalWindow => remainingSeconds <= 15;

  int get elapsedSeconds => totalSeconds - remainingSeconds;
}
