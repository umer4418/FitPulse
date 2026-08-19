import 'dart:async';

class CardioController {
  Timer? _timer;

  int seconds = 0;
  bool isRunning = false;

  // START
  void startTimer(Function() onUpdate) {
    if (isRunning) return;

    isRunning = true;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        seconds++;
        onUpdate();
      },
    );
  }

  // STOP / PAUSE
  void stopTimer(Function() onUpdate) {
    _timer?.cancel();
    _timer = null;

    isRunning = false;

    onUpdate();
  }

  // RESUME
  void resumeTimer(Function() onUpdate) {
    if (isRunning) return;

    isRunning = true;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        seconds++;
        onUpdate();
      },
    );

    onUpdate();
  }

  // RESET
  void resetTimer(Function() onUpdate) {
    _timer?.cancel();
    _timer = null;

    seconds = 0;
    isRunning = false;

    onUpdate();
  }

  // FORMAT TIME
  String get formattedTime {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  // DISPOSE
  void dispose() {
    _timer?.cancel();
  }
}