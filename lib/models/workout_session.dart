import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../services/sound_service.dart';
import 'workout_config.dart';

enum WorkoutPhase {
  active,
  restBetweenSets,
  restBetweenExercises,
  completed,
}

class WorkoutSession extends ChangeNotifier {
  WorkoutSession(this.config)
      : currentExerciseIndex = 0,
        currentSet = 1,
        phase = WorkoutPhase.active,
        remainingSeconds = 0,
        restDurationSeconds = 0,
        isPaused = false;

  final WorkoutConfig config;

  int currentExerciseIndex;
  int currentSet;
  WorkoutPhase phase;
  int remainingSeconds;
  int restDurationSeconds;
  bool isPaused;
  int? _pendingExerciseIndex;
  int? _pendingSet;

  Timer? _timer;

  int get exerciseNumber => currentExerciseIndex + 1;
  int get exerciseCount => config.exerciseCount;
  int get setsForCurrent => config.exercises[currentExerciseIndex].sets;
  bool get isResting =>
      phase == WorkoutPhase.restBetweenSets ||
      phase == WorkoutPhase.restBetweenExercises;
  bool get isCompleted => phase == WorkoutPhase.completed;

  double get restProgress {
    if (restDurationSeconds <= 0) return 0;
    return 1 - (remainingSeconds / restDurationSeconds);
  }

  String get phaseLabel {
    switch (phase) {
      case WorkoutPhase.active:
        return 'Entrenando';
      case WorkoutPhase.restBetweenSets:
        return 'Descanso entre series';
      case WorkoutPhase.restBetweenExercises:
        return 'Descanso entre ejercicios';
      case WorkoutPhase.completed:
        return 'Completado';
    }
  }

  void completeSet() {
    if (phase != WorkoutPhase.active) return;

    final span = _supersetSpan(currentExerciseIndex);
    if (span != null) {
      _completeSupersetSet(span);
      return;
    }

    final isLastSet = currentSet >= setsForCurrent;
    final isLastExercise = currentExerciseIndex >= config.exerciseCount - 1;

    if (!isLastSet) {
      _startRestOrSkip(
        WorkoutPhase.restBetweenSets,
        config.restAfterSets(currentExerciseIndex),
      );
      return;
    }

    if (!isLastExercise) {
      _startRestOrSkip(
        WorkoutPhase.restBetweenExercises,
        config.restAfterExercise(currentExerciseIndex),
      );
      return;
    }

    _finishWorkout();
  }

  void _completeSupersetSet((int, int) span) {
    final end = span.$2;
    final start = span.$1;
    final sets = config.exercises[start].sets;

    if (currentExerciseIndex < end) {
      currentExerciseIndex += 1;
      phase = WorkoutPhase.active;
      remainingSeconds = 0;
      restDurationSeconds = 0;
      notifyListeners();
      return;
    }

    if (currentSet < sets) {
      _pendingExerciseIndex = start;
      _pendingSet = currentSet + 1;
      _startRestOrSkip(
        WorkoutPhase.restBetweenSets,
        config.restAfterSets(currentExerciseIndex),
      );
      return;
    }

    if (end < config.exerciseCount - 1) {
      _pendingExerciseIndex = end + 1;
      _pendingSet = 1;
      _startRestOrSkip(
        WorkoutPhase.restBetweenExercises,
        config.restAfterExercise(currentExerciseIndex),
      );
      return;
    }

    _finishWorkout();
  }

  (int, int)? _supersetSpan(int index) {
    final id = config.exercises[index].supersetId;
    if (id == null) return null;
    var start = index;
    while (start > 0 && config.exercises[start - 1].supersetId == id) {
      start--;
    }
    var end = index;
    while (end + 1 < config.exerciseCount &&
        config.exercises[end + 1].supersetId == id) {
      end++;
    }
    return (start, end);
  }

  void _finishWorkout() {
    _stopTimer();
    phase = WorkoutPhase.completed;
    remainingSeconds = 0;
    restDurationSeconds = 0;
    unawaited(SoundService.instance.playComplete());
    notifyListeners();
  }

  void skipRest() {
    if (!isResting) return;
    _advanceAfterRest(playSound: false);
  }

  void restartRest() {
    if (!isResting) return;
    _startRest(phase, restDurationSeconds);
  }

  void togglePause() {
    if (!isResting) return;
    isPaused = !isPaused;
    notifyListeners();
  }

  void abandon() {
    _stopTimer();
  }

  void _startRestOrSkip(WorkoutPhase restPhase, int seconds) {
    if (seconds <= 0) {
      phase = restPhase;
      restDurationSeconds = 0;
      remainingSeconds = 0;
      _advanceAfterRest(playSound: false);
      return;
    }
    _startRest(restPhase, seconds);
  }

  void _startRest(WorkoutPhase restPhase, int seconds) {
    _stopTimer();
    phase = restPhase;
    restDurationSeconds = seconds;
    remainingSeconds = seconds;
    isPaused = false;
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (isPaused) return;
      if (remainingSeconds <= 1) {
        HapticFeedback.mediumImpact();
        unawaited(SoundService.instance.playRestDone());
        _advanceAfterRest(playSound: false);
        return;
      }
      remainingSeconds -= 1;
      notifyListeners();
    });
  }

  void _advanceAfterRest({required bool playSound}) {
    _stopTimer();
    isPaused = false;
    if (playSound) {
      unawaited(SoundService.instance.playRestDone());
    }

    final pendingExercise = _pendingExerciseIndex;
    final pendingSet = _pendingSet;
    _pendingExerciseIndex = null;
    _pendingSet = null;
    if (pendingExercise != null && pendingSet != null) {
      currentExerciseIndex = pendingExercise;
      currentSet = pendingSet;
      phase = WorkoutPhase.active;
      remainingSeconds = 0;
      restDurationSeconds = 0;
      notifyListeners();
      return;
    }

    if (phase == WorkoutPhase.restBetweenSets) {
      currentSet += 1;
      phase = WorkoutPhase.active;
      remainingSeconds = 0;
      restDurationSeconds = 0;
      notifyListeners();
      return;
    }

    if (phase == WorkoutPhase.restBetweenExercises) {
      currentExerciseIndex += 1;
      currentSet = 1;
      phase = WorkoutPhase.active;
      remainingSeconds = 0;
      restDurationSeconds = 0;
      notifyListeners();
    }
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}
