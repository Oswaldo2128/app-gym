import 'package:flutter_test/flutter_test.dart';

import 'package:app_gym/models/exercise_catalog.dart';
import 'package:app_gym/models/workout_config.dart';
import 'package:app_gym/models/today_workouts.dart';
import 'package:app_gym/models/workout_session.dart';
import 'package:app_gym/services/sound_service.dart';

void main() {
  setUp(() {
    SoundService.enabled = false;
  });

  test('advances sets then exercises with distinct rest phases', () {
    final config = WorkoutConfig(
      categories: const [MuscleCategory.pecho],
      exercises: const [
        WorkoutExerciseSlot(exerciseId: 'press_mancuernas', sets: 2),
        WorkoutExerciseSlot(exerciseId: 'aperturas', sets: 1),
      ],
      repsPerSet: 12,
      restBetweenSetsSeconds: 30,
      restBetweenExercisesSeconds: 90,
    );
    final session = WorkoutSession(config);

    expect(session.phase, WorkoutPhase.active);
    expect(session.exerciseNumber, 1);
    expect(session.currentSet, 1);

    session.completeSet();
    expect(session.phase, WorkoutPhase.restBetweenSets);
    expect(session.remainingSeconds, 30);

    session.skipRest();
    expect(session.phase, WorkoutPhase.active);
    expect(session.currentSet, 2);

    session.completeSet();
    expect(session.phase, WorkoutPhase.restBetweenExercises);
    expect(session.remainingSeconds, 90);

    session.remainingSeconds = 40;
    session.restartRest();
    expect(session.phase, WorkoutPhase.restBetweenExercises);
    expect(session.remainingSeconds, 90);
    expect(session.isPaused, isFalse);

    session.skipRest();
    expect(session.phase, WorkoutPhase.active);
    expect(session.exerciseNumber, 2);
    expect(session.currentSet, 1);
    expect(session.setsForCurrent, 1);
    expect(config.exerciseAt(1).name, 'Aperturas en banco con mancuernas');
    expect(config.repsAt(1), 12);

    session.completeSet();
    expect(session.phase, WorkoutPhase.completed);

    session.dispose();
  });

  test('preset-style rest follows each exercise', () {
    final config = WorkoutConfig(
      categories: const [MuscleCategory.core],
      exercises: const [
        WorkoutExerciseSlot(
          exerciseId: 'plancha',
          sets: 2,
          dose: '20–40 s',
          restSeconds: 60,
        ),
        WorkoutExerciseSlot(
          exerciseId: 'dead_bug',
          sets: 1,
          dose: '10–12 por lado',
          restSeconds: 45,
        ),
      ],
      repsPerSet: 12,
      restBetweenSetsSeconds: 30,
      restBetweenExercisesSeconds: 90,
    );
    final session = WorkoutSession(config);

    expect(config.exercises.first.workTarget, '20–40 s');
    expect(config.exercises[1].workTarget, '10–12 por lado');

    session.completeSet();
    expect(session.phase, WorkoutPhase.restBetweenSets);
    expect(session.remainingSeconds, 60);

    session.skipRest();
    session.completeSet();
    expect(session.phase, WorkoutPhase.restBetweenExercises);
    expect(session.remainingSeconds, 60);

    session.dispose();
  });

  test('zero rest skips the timer and advances the set', () {
    final config = WorkoutConfig(
      categories: const [MuscleCategory.cardio],
      exercises: const [
        WorkoutExerciseSlot(
          exerciseId: 'caminata_bici',
          sets: 2,
          dose: '20–30 min',
          restSeconds: 0,
        ),
      ],
      repsPerSet: 1,
      restBetweenSetsSeconds: 60,
      restBetweenExercisesSeconds: 90,
    );
    final session = WorkoutSession(config);

    session.completeSet();
    expect(session.phase, WorkoutPhase.active);
    expect(session.currentSet, 2);

    session.completeSet();
    expect(session.phase, WorkoutPhase.completed);

    session.dispose();
  });

  test('superset alternates exercises and rests after the pair', () {
    final config = WorkoutConfig(
      categories: const [MuscleCategory.brazo],
      exercises: const [
        WorkoutExerciseSlot(
          exerciseId: 'extension_triceps',
          sets: 2,
          restSeconds: 0,
          supersetId: 'brazos',
        ),
        WorkoutExerciseSlot(
          exerciseId: 'curl_alternado',
          sets: 2,
          restSeconds: 60,
          supersetId: 'brazos',
        ),
        WorkoutExerciseSlot(
          exerciseId: 'plancha',
          sets: 1,
          restSeconds: 45,
        ),
      ],
      repsPerSet: 12,
      restBetweenSetsSeconds: 30,
      restBetweenExercisesSeconds: 90,
    );
    final session = WorkoutSession(config);

    session.completeSet();
    expect(session.phase, WorkoutPhase.active);
    expect(session.exerciseNumber, 2);
    expect(session.currentSet, 1);

    session.completeSet();
    expect(session.phase, WorkoutPhase.restBetweenSets);
    expect(session.remainingSeconds, 60);

    session.skipRest();
    expect(session.phase, WorkoutPhase.active);
    expect(session.exerciseNumber, 1);
    expect(session.currentSet, 2);

    session.completeSet();
    expect(session.exerciseNumber, 2);
    expect(session.currentSet, 2);
    expect(session.phase, WorkoutPhase.active);

    session.completeSet();
    expect(session.phase, WorkoutPhase.restBetweenExercises);
    expect(session.remainingSeconds, 60);

    session.skipRest();
    expect(session.exerciseNumber, 3);
    expect(session.currentSet, 1);

    session.completeSet();
    expect(session.phase, WorkoutPhase.completed);

    session.dispose();
  });

  test('uneven superset finishes the longer exercise alone', () {
    final config = WorkoutConfig(
      categories: const [MuscleCategory.pierna, MuscleCategory.core],
      exercises: const [
        WorkoutExerciseSlot(
          exerciseId: 'goblet_kb',
          sets: 3,
          restSeconds: 90,
          supersetId: 'par',
        ),
        WorkoutExerciseSlot(
          exerciseId: 'dead_bug',
          sets: 2,
          dose: '10/lado',
          restSeconds: 90,
          supersetId: 'par',
        ),
      ],
      repsPerSet: 10,
      restBetweenSetsSeconds: 60,
      restBetweenExercisesSeconds: 90,
    );
    final session = WorkoutSession(config);

    expect(config.exercises[1].workTarget, '10/lado');

    session.completeSet();
    expect(session.exerciseNumber, 2);
    expect(session.currentSet, 1);
    expect(session.phase, WorkoutPhase.active);

    session.completeSet();
    expect(session.phase, WorkoutPhase.restBetweenSets);
    session.skipRest();
    expect(session.exerciseNumber, 1);
    expect(session.currentSet, 2);

    session.completeSet();
    expect(session.exerciseNumber, 2);
    expect(session.currentSet, 2);
    session.completeSet();
    session.skipRest();
    expect(session.exerciseNumber, 1);
    expect(session.currentSet, 3);
    expect(session.phase, WorkoutPhase.active);

    session.completeSet();
    expect(session.phase, WorkoutPhase.completed);

    session.dispose();
  });

  test('timed blocks advance on their own and keep the same sounds path', () {
    final config = WorkoutConfig(
      categories: const [MuscleCategory.pecho],
      exercises: const [
        WorkoutExerciseSlot(
          exerciseId: 'movilidad',
          displayName: 'Círculos de brazos',
          sets: 1,
          holdSeconds: 60,
          restSeconds: 0,
          blockLabel: 'Calentamiento',
        ),
        WorkoutExerciseSlot(
          exerciseId: 'press_mancuernas',
          sets: 1,
          restSeconds: 30,
        ),
      ],
      repsPerSet: 12,
      restBetweenSetsSeconds: 60,
      restBetweenExercisesSeconds: 90,
    );
    final session = WorkoutSession(config);

    expect(session.isHolding, isTrue);
    expect(session.remainingSeconds, 60);
    expect(session.isCounting, isTrue);

    session.togglePause();
    expect(session.isPaused, isTrue);
    session.restartRest();
    expect(session.remainingSeconds, 60);
    expect(session.isPaused, isFalse);

    session.skipRest();
    expect(session.phase, WorkoutPhase.active);
    expect(session.exerciseNumber, 2);
    expect(session.isHolding, isFalse);

    session.completeSet();
    expect(session.phase, WorkoutPhase.completed);

    session.dispose();
  });

  test('today routine follows the weekday', () {
    expect(todayKind(DateTime(2026, 11, 30)), TodayKind.push);
    expect(todayKind(DateTime(2026, 12, 1)), TodayKind.lower);
    expect(todayKind(DateTime(2026, 12, 2)), TodayKind.push);
    expect(todayKind(DateTime(2026, 12, 3)), TodayKind.lower);
    expect(todayKind(DateTime(2026, 12, 4)), isNull);

    final push = todayWorkout(TodayKind.push);
    expect(push.sessionTitle, 'Push + brazos');
    expect(push.exercises.first.isTimed, isTrue);
    expect(push.exercises.first.holdSeconds, 60);
    expect(push.exercises.first.restSeconds, 0);

    final lower = todayWorkout(TodayKind.lower);
    expect(lower.sessionTitle, 'Pierna + espalda + abdomen');
    expect(lower.exercises.first.label, 'Movilidad de cadera');
  });
}
