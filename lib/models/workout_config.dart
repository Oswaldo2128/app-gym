import 'exercise_catalog.dart';

class WorkoutExerciseSlot {
  const WorkoutExerciseSlot({
    required this.exerciseId,
    required this.sets,
    this.reps = 12,
    this.displayName,
    this.dose,
    this.restSeconds,
    this.restLabel,
  });

  final String exerciseId;
  final int sets;
  final int reps;

  /// Nombre visible en presets cuando difiere del catálogo.
  final String? displayName;

  /// Rango o duración, por ejemplo `12–18` o `20–40 s`.
  final String? dose;

  /// Descanso de este ejercicio. `null` usa el de la config.
  final int? restSeconds;

  /// Texto del descanso, por ejemplo `90–120 s` o `2 min`.
  final String? restLabel;

  GymExercise get exercise => ExerciseCatalog.byId(exerciseId);

  String get label => displayName ?? exercise.name;

  String get workTarget {
    final value = dose;
    if (value == null) return '$reps reps';
    if (value.contains('por ') ||
        value.contains(' s') ||
        value.contains('min')) {
      return value;
    }
    return '$value reps';
  }

  String get volumeText {
    if (sets == 1 && dose != null && dose!.contains('min')) return dose!;
    return '$sets x ${dose ?? reps}';
  }

  WorkoutExerciseSlot copyWith({
    String? exerciseId,
    int? sets,
    int? reps,
    String? displayName,
    String? dose,
    int? restSeconds,
    String? restLabel,
  }) {
    return WorkoutExerciseSlot(
      exerciseId: exerciseId ?? this.exerciseId,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      displayName: displayName ?? this.displayName,
      dose: dose ?? this.dose,
      restSeconds: restSeconds ?? this.restSeconds,
      restLabel: restLabel ?? this.restLabel,
    );
  }
}

class WorkoutConfig {
  const WorkoutConfig({
    required this.category,
    required this.exercises,
    required this.repsPerSet,
    required this.restBetweenSetsSeconds,
    required this.restBetweenExercisesSeconds,
    this.sessionTitle,
    this.namedExercises = true,
  });

  final MuscleCategory category;
  final List<WorkoutExerciseSlot> exercises;
  final int repsPerSet;
  final int restBetweenSetsSeconds;
  final int restBetweenExercisesSeconds;
  final String? sessionTitle;
  final bool namedExercises;

  int get exerciseCount => exercises.length;

  int totalSets() => exercises.fold(0, (sum, item) => item.sets + sum);

  List<int> get setsPerExercise =>
      exercises.map((e) => e.sets).toList(growable: false);

  GymExercise exerciseAt(int index) => exercises[index].exercise;

  int repsAt(int index) => exercises[index].reps;

  int restAfterSets(int exerciseIndex) =>
      exercises[exerciseIndex].restSeconds ?? restBetweenSetsSeconds;

  int restAfterExercise(int exerciseIndex) =>
      exercises[exerciseIndex].restSeconds ?? restBetweenExercisesSeconds;

  bool get hasCustomDoses => exercises.any((slot) => slot.dose != null);

  static WorkoutConfig defaultsFor(MuscleCategory category) {
    final catalog = ExerciseCatalog.byCategory(category);
    final picked = catalog.take(3).toList();
    while (picked.length < 3) {
      picked.add(catalog.first);
    }
    return WorkoutConfig(
      category: category,
      namedExercises: true,
      exercises: [
        for (final item in picked)
          WorkoutExerciseSlot(exerciseId: item.id, sets: 5, reps: 12),
      ],
      repsPerSet: 12,
      restBetweenSetsSeconds: 60,
      restBetweenExercisesSeconds: 90,
    );
  }

  static WorkoutConfig defaultsAnonymous() {
    return WorkoutConfig(
      category: MuscleCategory.pecho,
      namedExercises: false,
      sessionTitle: 'Sesión personalizada',
      exercises: const [
        WorkoutExerciseSlot(exerciseId: 'flexiones', sets: 5, reps: 12),
        WorkoutExerciseSlot(exerciseId: 'flexiones', sets: 5, reps: 12),
        WorkoutExerciseSlot(exerciseId: 'flexiones', sets: 5, reps: 12),
      ],
      repsPerSet: 12,
      restBetweenSetsSeconds: 60,
      restBetweenExercisesSeconds: 90,
    );
  }
}
