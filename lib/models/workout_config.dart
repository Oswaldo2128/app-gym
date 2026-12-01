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
    this.supersetId,
    this.load,
    this.holdSeconds,
    this.blockLabel,
    this.cue,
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

  /// Si dos ejercicios seguidos comparten id, se alternan como superserie.
  final String? supersetId;

  /// Carga visible, por ejemplo `8–10 kg`.
  final String? load;

  /// Si está puesto, esta parte se cuenta sola en lugar de pulsar Aceptar.
  final int? holdSeconds;

  /// Bloque visible, por ejemplo Calentamiento o Pecho.
  final String? blockLabel;

  /// Indicación corta de cómo hacer el movimiento.
  final String? cue;

  bool get isTimed => (holdSeconds ?? 0) > 0;

  GymExercise get exercise => ExerciseCatalog.byId(exerciseId);

  String get label => displayName ?? exercise.name;

  bool get _doseIsDescriptive {
    final value = dose;
    if (value == null) return false;
    return value.contains('por ') ||
        value.contains('/') ||
        value.contains(' s') ||
        value.contains('min') ||
        !RegExp(r'\d').hasMatch(value);
  }

  String get workTarget {
    final value = dose;
    if (value == null) return '$reps reps';
    if (_doseIsDescriptive) return value;
    return '$value reps';
  }

  String get volumeText {
    final value = dose;
    final base = sets == 1 &&
            value != null &&
            (value.contains('min') || !RegExp(r'\d').hasMatch(value))
        ? value
        : '$sets x ${value ?? reps}';
    final weight = load;
    if (weight == null || weight.isEmpty) return base;
    return '$base · $weight';
  }

  WorkoutExerciseSlot copyWith({
    String? exerciseId,
    int? sets,
    int? reps,
    String? displayName,
    String? dose,
    int? restSeconds,
    String? restLabel,
    String? supersetId,
    String? load,
    int? holdSeconds,
    String? blockLabel,
    String? cue,
  }) {
    return WorkoutExerciseSlot(
      exerciseId: exerciseId ?? this.exerciseId,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      displayName: displayName ?? this.displayName,
      dose: dose ?? this.dose,
      restSeconds: restSeconds ?? this.restSeconds,
      restLabel: restLabel ?? this.restLabel,
      supersetId: supersetId ?? this.supersetId,
      load: load ?? this.load,
      holdSeconds: holdSeconds ?? this.holdSeconds,
      blockLabel: blockLabel ?? this.blockLabel,
      cue: cue ?? this.cue,
    );
  }
}

class WorkoutConfig {
  const WorkoutConfig({
    required this.categories,
    required this.exercises,
    required this.repsPerSet,
    required this.restBetweenSetsSeconds,
    required this.restBetweenExercisesSeconds,
    this.sessionTitle,
    this.namedExercises = true,
  });

  final List<MuscleCategory> categories;

  MuscleCategory get category => categories.first;

  String get categoriesLabel {
    final labels = categories.map((c) => c.label).toList();
    if (labels.length <= 1) return labels.first;
    if (labels.length == 2) return '${labels[0]} y ${labels[1]}';
    return '${labels.sublist(0, labels.length - 1).join(', ')} y ${labels.last}';
  }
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

  static WorkoutConfig defaultsFor(List<MuscleCategory> categories) {
    final picked = <GymExercise>[];
    if (categories.length <= 1) {
      final catalog = ExerciseCatalog.byCategories(categories);
      picked.addAll(catalog.take(3));
      while (picked.length < 3 && catalog.isNotEmpty) {
        picked.add(catalog.first);
      }
    } else {
      for (final category in categories) {
        final catalog = ExerciseCatalog.byCategory(category);
        if (catalog.isNotEmpty) picked.add(catalog.first);
      }
    }
    return WorkoutConfig(
      categories: categories,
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
      categories: const [MuscleCategory.pecho],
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
