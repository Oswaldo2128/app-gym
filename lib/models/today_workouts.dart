import 'exercise_catalog.dart';
import 'workout_config.dart';

enum TodayKind { push, lower }

/// Lunes y miércoles: push. Martes y jueves: pierna, espalda y abdomen.
TodayKind? todayKind([DateTime? date]) {
  final day = (date ?? DateTime.now()).weekday;
  if (day == DateTime.monday || day == DateTime.wednesday) {
    return TodayKind.push;
  }
  if (day == DateTime.tuesday || day == DateTime.thursday) {
    return TodayKind.lower;
  }
  return null;
}

WorkoutConfig todayWorkout(TodayKind kind) {
  return kind == TodayKind.push ? pushWorkout() : lowerWorkout();
}

WorkoutExerciseSlot _timed(
  String name,
  int seconds,
  String blockLabel, [
  String? cue,
]) {
  final dose = seconds >= 60 && seconds % 60 == 0
      ? '${seconds ~/ 60} min'
      : '$seconds s';
  return WorkoutExerciseSlot(
    exerciseId: 'movilidad',
    displayName: name,
    sets: 1,
    reps: 1,
    dose: dose,
    holdSeconds: seconds,
    restSeconds: 0,
    blockLabel: blockLabel,
    cue: cue,
  );
}

WorkoutExerciseSlot _lift(
  String exerciseId,
  String name,
  int sets,
  String dose,
  int restSeconds,
  String blockLabel,
  String cue, [
  String? supersetId,
]) {
  return WorkoutExerciseSlot(
    exerciseId: exerciseId,
    displayName: name,
    sets: sets,
    reps: 12,
    dose: dose,
    restSeconds: restSeconds,
    blockLabel: blockLabel,
    cue: cue,
    supersetId: supersetId,
  );
}

WorkoutConfig _session(
  String title,
  List<MuscleCategory> categories,
  List<WorkoutExerciseSlot> exercises,
) {
  return WorkoutConfig(
    categories: categories,
    exercises: exercises,
    repsPerSet: 12,
    restBetweenSetsSeconds: 60,
    restBetweenExercisesSeconds: 60,
    sessionTitle: title,
    namedExercises: true,
  );
}

WorkoutConfig pushWorkout() {
  return _session('Push + brazos', const [
    MuscleCategory.pecho,
    MuscleCategory.hombro,
    MuscleCategory.brazo,
  ], [
    _timed('Círculos de brazos', 60, 'Calentamiento'),
    _timed('Movilidad de hombros', 60, 'Calentamiento'),
    _timed(
      'Flexiones suaves contra una superficie elevada',
      60,
      'Calentamiento',
    ),
    _timed('Aperturas de brazos sin peso', 60, 'Calentamiento'),
    _timed('Press ligero con mancuernas', 60, 'Calentamiento'),
    _lift(
      'press_mancuernas',
      'Press de pecho con mancuernas',
      4,
      '10-12',
      90,
      'Pecho',
      'Trabaja la parte principal del pectoral. Baja controladamente y empuja sin chocar las mancuernas.',
    ),
    _lift(
      'press_inclinado_mancuernas',
      'Press inclinado con mancuernas',
      3,
      '10-12',
      90,
      'Pecho',
      'Banco a 30-45°. Enfócate en la zona superior del pecho.',
    ),
    _lift(
      'aperturas',
      'Aperturas con mancuernas',
      2,
      '12-15',
      60,
      'Pecho',
      'Mantén los codos ligeramente flexionados y controla el estiramiento.',
    ),
    _lift(
      'press_militar_sentado',
      'Press militar sentado',
      3,
      '10-12',
      75,
      'Hombros',
      'Espalda apoyada y abdomen firme.',
    ),
    _lift(
      'elevaciones_laterales',
      'Elevaciones laterales',
      3,
      '12-15',
      60,
      'Hombros',
      'Sube hasta la altura de los hombros sin balancearte.',
    ),
    _lift(
      'curl_biceps',
      'Curl de bíceps',
      3,
      '12',
      75,
      'Bíceps y tríceps',
      'Codos pegados al cuerpo.',
      'brazos-a',
    ),
    _lift(
      'extension_triceps_banda',
      'Extensión de tríceps sobre cabeza',
      3,
      '12',
      75,
      'Bíceps y tríceps',
      'Mantén los codos estables.',
      'brazos-a',
    ),
    _lift(
      'curl_martillo',
      'Curl martillo',
      2,
      '12',
      75,
      'Bíceps y tríceps',
      'Trabaja bíceps y braquial.',
      'brazos-b',
    ),
    _lift(
      'extension_triceps',
      'Extensión de tríceps acostado',
      2,
      '12',
      75,
      'Bíceps y tríceps',
      'Controla la bajada y evita abrir demasiado los codos.',
      'brazos-b',
    ),
    _timed('Estiramiento de pectoral', 30, 'Enfriamiento'),
    _timed('Estiramiento de bíceps', 30, 'Enfriamiento'),
    _timed(
      'Estiramiento de tríceps, brazo derecho',
      30,
      'Enfriamiento',
      '30 segundos por brazo.',
    ),
    _timed(
      'Estiramiento de tríceps, brazo izquierdo',
      30,
      'Enfriamiento',
      '30 segundos por brazo.',
    ),
    _timed('Movilidad suave de hombros', 60, 'Enfriamiento'),
  ]);
}

WorkoutConfig lowerWorkout() {
  return _session('Pierna + espalda + abdomen', const [
    MuscleCategory.pierna,
    MuscleCategory.espalda,
    MuscleCategory.core,
  ], [
    _timed('Movilidad de cadera', 60, 'Calentamiento'),
    _timed('Círculos de brazos', 60, 'Calentamiento'),
    _timed('Sentadillas sin peso', 60, 'Calentamiento'),
    _timed('Movilidad suave de columna', 60, 'Calentamiento'),
    _timed('Puente de glúteos sin peso', 60, 'Calentamiento'),
    _lift(
      'goblet_kb',
      'Sentadilla goblet',
      3,
      '12',
      75,
      'Piernas',
      'Sostén una mancuerna frente al pecho. Baja controladamente manteniendo el abdomen firme.',
    ),
    _lift(
      'zancada_atras_asistida',
      'Zancada hacia atrás',
      2,
      '10 por pierna',
      60,
      'Piernas',
      'Da un paso hacia atrás y mantén el torso estable. Si molesta la zona lumbar, sustituye por sentadilla a banco.',
    ),
    _lift(
      'hip_thrust_banco',
      'Puente de glúteos con mancuerna',
      3,
      '15',
      60,
      'Piernas',
      'Acuéstate boca arriba, coloca la mancuerna sobre la cadera y eleva la pelvis apretando los glúteos.',
    ),
    _lift(
      'elevaciones_gemelos',
      'Elevación de pantorrillas sentado',
      2,
      '15-20',
      45,
      'Piernas',
      'Coloca las mancuernas sobre los muslos. Eleva los talones y baja lentamente.',
    ),
    _lift(
      'jalon_banda',
      'Remo sentado con banda elástica',
      3,
      '12-15',
      70,
      'Espalda',
      'Siéntate con las piernas extendidas, la banda alrededor de los pies y lleva los codos hacia atrás. Mantén el torso estable.',
    ),
    _lift(
      'remo_mancuerna',
      'Remo unilateral con mancuerna',
      2,
      '12 por brazo',
      60,
      'Espalda',
      'Apoya una mano y una rodilla en el banco. Mantén la espalda neutra y lleva el codo hacia atrás.',
    ),
    _lift(
      'face_pull_banda',
      'Face pull con banda elástica',
      2,
      '15',
      60,
      'Espalda',
      'Fija la banda a un punto estable a la altura de la cara. Tira hacia tu rostro separando las manos.',
    ),
    _lift(
      'dead_bug',
      'Dead bug',
      2,
      '10 por lado',
      30,
      'Abdomen',
      'Mantén el abdomen contraído y controla el movimiento de brazos y piernas.',
    ),
    _lift(
      'dead_bug',
      'Toques de talón',
      2,
      '12 por lado',
      30,
      'Abdomen',
      'Acostado boca arriba y con las rodillas flexionadas, alterna tocando el suelo con cada talón.',
    ),
    _timed('Estiramiento suave de cuádriceps', 60, 'Enfriamiento'),
    _timed('Estiramiento de glúteos', 60, 'Enfriamiento'),
    _timed('Estiramiento de espalda', 60, 'Enfriamiento'),
    _timed('Movilidad de cadera', 60, 'Enfriamiento'),
    _timed('Respiración profunda', 60, 'Enfriamiento'),
  ]);
}
