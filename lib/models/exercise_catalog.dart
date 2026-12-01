import 'package:flutter/material.dart';

enum MuscleCategory {
  pecho,
  espalda,
  pierna,
  hombro,
  brazo,
  core,
  cardio,
}

enum MotionStyle {
  press,
  pull,
  squat,
  hinge,
  raise,
  curl,
  crunch,
  fly,
  cardio,
}

enum EquipmentType {
  bodyweight,
  dumbbells,
  benchDumbbells,
  benchBodyweight,
  inclineBenchDumbbells,
  inclineBenchBodyweight,
  dumbbellsBodyweight,
  barbell,
  band,
  kettlebell,
  cardio,
}

extension EquipmentTypeX on EquipmentType {
  String get label {
    switch (this) {
      case EquipmentType.bodyweight:
        return 'Peso corporal';
      case EquipmentType.dumbbells:
        return 'Mancuernas de 7 kg';
      case EquipmentType.benchDumbbells:
        return 'Banco plano + mancuernas de 7 kg';
      case EquipmentType.benchBodyweight:
        return 'Banco plano + peso corporal';
      case EquipmentType.inclineBenchDumbbells:
        return 'Banco inclinado + mancuernas de 7 kg';
      case EquipmentType.inclineBenchBodyweight:
        return 'Banco inclinado + peso corporal';
      case EquipmentType.dumbbellsBodyweight:
        return 'Mancuernas de 7 kg o peso corporal';
      case EquipmentType.barbell:
        return 'Barra';
      case EquipmentType.band:
        return 'Banda';
      case EquipmentType.kettlebell:
        return 'Kettlebell';
      case EquipmentType.cardio:
        return 'Cardio';
    }
  }
}

extension MuscleCategoryX on MuscleCategory {
  String get label {
    switch (this) {
      case MuscleCategory.pecho:
        return 'Pecho';
      case MuscleCategory.espalda:
        return 'Espalda';
      case MuscleCategory.pierna:
        return 'Pierna';
      case MuscleCategory.hombro:
        return 'Hombro';
      case MuscleCategory.brazo:
        return 'Brazo';
      case MuscleCategory.core:
        return 'Core';
      case MuscleCategory.cardio:
        return 'Cardio';
    }
  }

  String get subtitle {
    if (this == MuscleCategory.cardio) return 'Sin peso extra';
    return 'Peso corporal, banco, mancuernas, banda o kettlebell';
  }

  IconData get icon {
    switch (this) {
      case MuscleCategory.pecho:
        return Icons.fitness_center;
      case MuscleCategory.espalda:
        return Icons.accessibility_new;
      case MuscleCategory.pierna:
        return Icons.directions_run;
      case MuscleCategory.hombro:
        return Icons.sports_gymnastics;
      case MuscleCategory.brazo:
        return Icons.back_hand;
      case MuscleCategory.core:
        return Icons.self_improvement;
      case MuscleCategory.cardio:
        return Icons.directions_bike;
    }
  }
}

class GymExercise {
  const GymExercise({
    required this.id,
    required this.name,
    required this.category,
    required this.motion,
    required this.cue,
    required this.equipment,
  });

  final String id;
  final String name;
  final MuscleCategory category;
  final MotionStyle motion;
  final String cue;
  final EquipmentType equipment;
}

/// Ejercicios con peso corporal, banco plano, banco inclinado
/// y dos mancuernas de 7 kg, solos o combinados.
/// Dentro de cada grupo, el primero es el más útil para armar la sesión.
class ExerciseCatalog {
  static const List<GymExercise> all = [
    // Pecho
    GymExercise(
      id: 'press_mancuernas',
      name: 'Press de banca con mancuernas',
      category: MuscleCategory.pecho,
      motion: MotionStyle.press,
      cue: 'En banco plano, baja al pecho y empuja las dos de 7 kg',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'press_inclinado_mancuernas',
      name: 'Press inclinado con mancuernas',
      category: MuscleCategory.pecho,
      motion: MotionStyle.press,
      cue: 'Banco a 30-45°. Empuja hacia arriba y un poco atrás',
      equipment: EquipmentType.inclineBenchDumbbells,
    ),
    GymExercise(
      id: 'flexiones',
      name: 'Flexión de peso corporal',
      category: MuscleCategory.pecho,
      motion: MotionStyle.press,
      cue: 'Cuerpo recto, pecho cerca del piso',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'aperturas',
      name: 'Aperturas en banco con mancuernas',
      category: MuscleCategory.pecho,
      motion: MotionStyle.fly,
      cue: 'En banco plano, abre en arco y junta arriba',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'aperturas_inclinadas',
      name: 'Aperturas inclinadas con mancuernas',
      category: MuscleCategory.pecho,
      motion: MotionStyle.fly,
      cue: 'Banco inclinado, abre con control y junta arriba',
      equipment: EquipmentType.inclineBenchDumbbells,
    ),
    GymExercise(
      id: 'press_piso_mancuernas',
      name: 'Press en el piso con mancuernas',
      category: MuscleCategory.pecho,
      motion: MotionStyle.press,
      cue: 'Sin banco: acostado, codos a 45° y empuja',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'flexiones_inclinadas',
      name: 'Flexiones con manos en el banco',
      category: MuscleCategory.pecho,
      motion: MotionStyle.press,
      cue: 'Manos en el banco plano, cuerpo en línea',
      equipment: EquipmentType.benchBodyweight,
    ),
    GymExercise(
      id: 'flexiones_pies_banco',
      name: 'Flexiones con pies en el banco',
      category: MuscleCategory.pecho,
      motion: MotionStyle.press,
      cue: 'Pies arriba en el banco, baja el pecho al piso',
      equipment: EquipmentType.benchBodyweight,
    ),
    GymExercise(
      id: 'flexiones_banco_inclinado',
      name: 'Flexiones en banco inclinado',
      category: MuscleCategory.pecho,
      motion: MotionStyle.press,
      cue: 'Manos en el banco inclinado, cuerpo en línea',
      equipment: EquipmentType.inclineBenchBodyweight,
    ),
    // Espalda
    GymExercise(
      id: 'remo_dos_mancuernas',
      name: 'Remo con mancuernas',
      category: MuscleCategory.espalda,
      motion: MotionStyle.pull,
      cue: 'Inclínate, codos cerca y aprieta la espalda',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'remo_mancuerna',
      name: 'Remo a una mano en banco',
      category: MuscleCategory.espalda,
      motion: MotionStyle.pull,
      cue: 'Rodilla y mano en el banco, tira la mancuerna a la cadera',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'remo_inclinado',
      name: 'Remo en banco inclinado',
      category: MuscleCategory.espalda,
      motion: MotionStyle.pull,
      cue: 'Pecho apoyado en el banco inclinado, tira las dos mancuernas',
      equipment: EquipmentType.inclineBenchDumbbells,
    ),
    GymExercise(
      id: 'pullover_mancuerna',
      name: 'Pullover en banco',
      category: MuscleCategory.espalda,
      motion: MotionStyle.pull,
      cue: 'Apoya la espalda en el banco y lleva la mancuerna atrás',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'peso_muerto_mancuernas',
      name: 'Peso muerto con mancuernas',
      category: MuscleCategory.espalda,
      motion: MotionStyle.hinge,
      cue: 'Mancuernas a los lados, cadera atrás, espalda neutra',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'superman',
      name: 'Superman',
      category: MuscleCategory.espalda,
      motion: MotionStyle.raise,
      cue: 'Levanta pecho y piernas a la vez',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'remo_pecho_apoyado',
      name: 'Remo con pecho apoyado',
      category: MuscleCategory.espalda,
      motion: MotionStyle.pull,
      cue: 'Pecho pegado al banco, columna quieta, tira hacia la cadera',
      equipment: EquipmentType.inclineBenchDumbbells,
    ),
    GymExercise(
      id: 'jalon_banda',
      name: 'Jalón con banda',
      category: MuscleCategory.espalda,
      motion: MotionStyle.pull,
      cue: 'Ancla la banda arriba. Tira hacia el pecho con los codos hacia abajo',
      equipment: EquipmentType.band,
    ),
    // Pierna
    GymExercise(
      id: 'sentadilla_goblet',
      name: 'Sentadilla goblet',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Las dos mancuernas de 7 kg al pecho y baja profundo',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'zancadas',
      name: 'Zancadas con mancuernas',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Una mancuerna en cada mano, paso largo',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'peso_muerto_rumano',
      name: 'Peso muerto rumano',
      category: MuscleCategory.pierna,
      motion: MotionStyle.hinge,
      cue: 'Mancuernas frente a los muslos, cadera atrás',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'sentadilla_bulgara',
      name: 'Sentadilla búlgara',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Pie trasero en el banco, mancuernas a los lados',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'hip_thrust_banco',
      name: 'Hip thrust en banco',
      category: MuscleCategory.pierna,
      motion: MotionStyle.hinge,
      cue: 'Espalda en el banco, mancuerna en la pelvis, empuja arriba',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'step_up_banco',
      name: 'Step-up al banco',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Sube al banco con una pierna; puedes llevar mancuernas',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'sentadilla',
      name: 'Sentadilla de peso corporal',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Baja profunda, pecho alto',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'puente_gluteos',
      name: 'Puente de glúteos',
      category: MuscleCategory.pierna,
      motion: MotionStyle.hinge,
      cue: 'Empuja la cadera; opcional una mancuerna en la pelvis',
      equipment: EquipmentType.dumbbellsBodyweight,
    ),
    GymExercise(
      id: 'elevaciones_gemelos',
      name: 'Elevaciones de gemelos',
      category: MuscleCategory.pierna,
      motion: MotionStyle.raise,
      cue: 'Sube a puntas; puedes sostener las mancuernas',
      equipment: EquipmentType.dumbbellsBodyweight,
    ),
    GymExercise(
      id: 'gemelos_banco',
      name: 'Gemelos en el borde del banco',
      category: MuscleCategory.pierna,
      motion: MotionStyle.raise,
      cue: 'Puntas en el borde, baja el talón y sube',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'zancada_inversa',
      name: 'Zancada inversa',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Paso atrás, rodilla estable, mancuernas a los lados',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'hip_thrust_una_pierna',
      name: 'Hip thrust a una pierna',
      category: MuscleCategory.pierna,
      motion: MotionStyle.hinge,
      cue: 'Espalda en el banco, una pierna, mancuerna en la pelvis',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'peso_muerto_b_stance',
      name: 'Peso muerto B-stance',
      category: MuscleCategory.pierna,
      motion: MotionStyle.hinge,
      cue: 'Pie de atrás en punta y carga la pierna de adelante',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'sentadilla_sumo',
      name: 'Sentadilla sumo con mancuernas',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Pies anchos, las dos mancuernas entre las piernas',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'gemelos_una_pierna',
      name: 'Elevación de talones a una pierna',
      category: MuscleCategory.pierna,
      motion: MotionStyle.raise,
      cue: 'Una pierna, sube el talón; puedes apoyarte en el banco',
      equipment: EquipmentType.dumbbellsBodyweight,
    ),
    GymExercise(
      id: 'sentadilla_isometrica',
      name: 'Sentadilla isométrica en pared',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Espalda en la pared, rodillas cerca de 90° y aguanta',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'curl_femoral_toalla',
      name: 'Curl femoral con toalla',
      category: MuscleCategory.pierna,
      motion: MotionStyle.curl,
      cue: 'Acostado, talones sobre la toalla y desliza hacia ti',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'goblet_kb',
      name: 'Sentadilla goblet con kettlebell',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Kettlebell al pecho, baja con la columna neutra y el abdomen activo',
      equipment: EquipmentType.kettlebell,
    ),
    GymExercise(
      id: 'goblet_banco',
      name: 'Goblet a banco',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Baja hasta tocar el banco con control y sube sin rebote',
      equipment: EquipmentType.kettlebell,
    ),
    GymExercise(
      id: 'split_squat_asistido',
      name: 'Split squat asistido',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Apóyate en una pared o banco. Baja la rodilla de atrás sin arquear la lumbar',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'extension_rodilla_banda',
      name: 'Extensión de rodilla con banda',
      category: MuscleCategory.pierna,
      motion: MotionStyle.press,
      cue: 'Banda anclada detrás. Extiende la rodilla sin bloquearla de golpe',
      equipment: EquipmentType.band,
    ),
    GymExercise(
      id: 'curl_femoral_banda',
      name: 'Curl femoral con banda',
      category: MuscleCategory.pierna,
      motion: MotionStyle.curl,
      cue: 'Boca abajo, banda en el tobillo. Lleva el talón al glúteo sin despegar la pelvis',
      equipment: EquipmentType.band,
    ),
    GymExercise(
      id: 'hip_thrust_barra',
      name: 'Hip thrust con barra',
      category: MuscleCategory.pierna,
      motion: MotionStyle.hinge,
      cue: 'Espalda en el banco, barra en la cadera. Empuja con glúteo y abdomen activo',
      equipment: EquipmentType.barbell,
    ),
    GymExercise(
      id: 'zancada_atras_asistida',
      name: 'Zancada atrás asistida',
      category: MuscleCategory.pierna,
      motion: MotionStyle.squat,
      cue: 'Manos apoyadas. Paso atrás corto, rodilla estable y torso erguido',
      equipment: EquipmentType.bodyweight,
    ),
    // Hombro
    GymExercise(
      id: 'press_hombro_mancuernas',
      name: 'Press de hombro',
      category: MuscleCategory.hombro,
      motion: MotionStyle.press,
      cue: 'De pie, empuja las dos mancuernas de 7 kg arriba',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'press_hombro_banco',
      name: 'Press de hombro en banco inclinado',
      category: MuscleCategory.hombro,
      motion: MotionStyle.press,
      cue: 'Sentado, espalda en el banco inclinado, empuja arriba',
      equipment: EquipmentType.inclineBenchDumbbells,
    ),
    GymExercise(
      id: 'press_militar_sentado',
      name: 'Press militar sentado',
      category: MuscleCategory.hombro,
      motion: MotionStyle.press,
      cue: 'Banco casi vertical, empuja las dos mancuernas arriba',
      equipment: EquipmentType.inclineBenchDumbbells,
    ),
    GymExercise(
      id: 'elevaciones_laterales',
      name: 'Laterales de hombro',
      category: MuscleCategory.hombro,
      motion: MotionStyle.raise,
      cue: 'Sube hasta el hombro y baja lento',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'pajaros',
      name: 'Pájaros (deltoides posterior)',
      category: MuscleCategory.hombro,
      motion: MotionStyle.fly,
      cue: 'Inclínate y abre los brazos con las mancuernas',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'pajaros_inclinado',
      name: 'Pájaros en banco inclinado',
      category: MuscleCategory.hombro,
      motion: MotionStyle.fly,
      cue: 'Pecho apoyado, abre los brazos hacia los lados',
      equipment: EquipmentType.inclineBenchDumbbells,
    ),
    GymExercise(
      id: 'rotacion_externa',
      name: 'Rotación externa de hombro',
      category: MuscleCategory.hombro,
      motion: MotionStyle.pull,
      cue: 'Codo pegado al costado, abre el antebrazo hacia afuera',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'flexiones_pike',
      name: 'Flexiones pike',
      category: MuscleCategory.hombro,
      motion: MotionStyle.press,
      cue: 'Cadera alta, baja la cabeza hacia el piso',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'face_pull_banda',
      name: 'Face pull con banda',
      category: MuscleCategory.hombro,
      motion: MotionStyle.pull,
      cue: 'Banda a la altura de la cara. Abre y lleva las manos hacia las sienes',
      equipment: EquipmentType.band,
    ),
    // Brazo
    GymExercise(
      id: 'curl_biceps',
      name: 'Curl bíceps con mancuernas',
      category: MuscleCategory.brazo,
      motion: MotionStyle.curl,
      cue: 'Codos fijos, mancuernas de 7 kg, sin balancear',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'curl_alternado',
      name: 'Curl de bíceps alternado',
      category: MuscleCategory.brazo,
      motion: MotionStyle.curl,
      cue: 'Sube una mancuerna y luego la otra, codos quietos',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'curl_inclinado',
      name: 'Curl en banco inclinado',
      category: MuscleCategory.brazo,
      motion: MotionStyle.curl,
      cue: 'Espalda apoyada, baja los brazos y sube sin balancear',
      equipment: EquipmentType.inclineBenchDumbbells,
    ),
    GymExercise(
      id: 'curl_martillo',
      name: 'Curl martillo con mancuernas',
      category: MuscleCategory.brazo,
      motion: MotionStyle.curl,
      cue: 'Agarre neutro y control',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'extension_triceps',
      name: 'Extensión de tríceps overhead',
      category: MuscleCategory.brazo,
      motion: MotionStyle.press,
      cue: 'Una mancuerna de 7 kg detrás de la cabeza',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'patada_triceps',
      name: 'Patada de tríceps',
      category: MuscleCategory.brazo,
      motion: MotionStyle.press,
      cue: 'Apoya una mano en el banco y extiende el brazo atrás',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'extension_triceps_banco',
      name: 'Extensión de tríceps en banco',
      category: MuscleCategory.brazo,
      motion: MotionStyle.press,
      cue: 'Acostado en el banco, baja las mancuernas hacia la frente',
      equipment: EquipmentType.benchDumbbells,
    ),
    GymExercise(
      id: 'fondos_triceps',
      name: 'Fondos de tríceps en banco',
      category: MuscleCategory.brazo,
      motion: MotionStyle.press,
      cue: 'Manos en el borde del banco, baja y empuja',
      equipment: EquipmentType.benchBodyweight,
    ),
    GymExercise(
      id: 'flexiones_diamante',
      name: 'Flexiones diamante',
      category: MuscleCategory.brazo,
      motion: MotionStyle.press,
      cue: 'Manos juntas bajo el pecho, codos cerca del cuerpo',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'extension_triceps_banda',
      name: 'Extensión de tríceps con banda',
      category: MuscleCategory.brazo,
      motion: MotionStyle.press,
      cue: 'Banda anclada arriba o bajo el pie. Extiende el codo sin mover el hombro',
      equipment: EquipmentType.band,
    ),
    // Core
    GymExercise(
      id: 'plancha',
      name: 'Plancha',
      category: MuscleCategory.core,
      motion: MotionStyle.crunch,
      cue: 'Cuerpo en línea, abdomen activo',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'plancha_lateral',
      name: 'Plancha lateral',
      category: MuscleCategory.core,
      motion: MotionStyle.crunch,
      cue: 'Cuerpo alineado de lado, cadera arriba',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'hollow_hold',
      name: 'Hollow hold',
      category: MuscleCategory.core,
      motion: MotionStyle.crunch,
      cue: 'Espalda baja pegada al piso, brazos y piernas largos',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'dead_bug',
      name: 'Dead bug',
      category: MuscleCategory.core,
      motion: MotionStyle.crunch,
      cue: 'Espalda pegada al piso, extiende el lado opuesto',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'elevacion_piernas',
      name: 'Elevación de piernas',
      category: MuscleCategory.core,
      motion: MotionStyle.raise,
      cue: 'Sube con control sin balancear',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'crunch_banco',
      name: 'Crunch en banco',
      category: MuscleCategory.core,
      motion: MotionStyle.crunch,
      cue: 'Siéntate en el banco, recuéstate y sube el torso',
      equipment: EquipmentType.benchBodyweight,
    ),
    GymExercise(
      id: 'elevacion_piernas_banco',
      name: 'Elevación de piernas en banco',
      category: MuscleCategory.core,
      motion: MotionStyle.raise,
      cue: 'Siéntate al borde, sujétate y sube las piernas',
      equipment: EquipmentType.benchBodyweight,
    ),
    GymExercise(
      id: 'russian_twist',
      name: 'Russian twist',
      category: MuscleCategory.core,
      motion: MotionStyle.crunch,
      cue: 'Gira el torso con una mancuerna de 7 kg',
      equipment: EquipmentType.dumbbells,
    ),
    GymExercise(
      id: 'bird_dog',
      name: 'Bird dog',
      category: MuscleCategory.core,
      motion: MotionStyle.raise,
      cue: 'En cuadrupedia, extiende brazo y pierna opuestos. La lumbar no se hunde',
      equipment: EquipmentType.bodyweight,
    ),
    // Cardio
    GymExercise(
      id: 'caminata_bici',
      name: 'Caminata rápida o bici',
      category: MuscleCategory.cardio,
      motion: MotionStyle.cardio,
      cue: 'Ritmo constante durante todo el bloque',
      equipment: EquipmentType.cardio,
    ),
    GymExercise(
      id: 'escaladores',
      name: 'Escaladores',
      category: MuscleCategory.cardio,
      motion: MotionStyle.cardio,
      cue: 'En plancha, lleva las rodillas al pecho alternando',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'saltos_tijera',
      name: 'Saltos de tijera',
      category: MuscleCategory.cardio,
      motion: MotionStyle.cardio,
      cue: 'Salta abriendo brazos y piernas',
      equipment: EquipmentType.bodyweight,
    ),
    GymExercise(
      id: 'frontenis',
      name: 'Frontenis',
      category: MuscleCategory.cardio,
      motion: MotionStyle.cardio,
      cue: 'Juega el partido, hidrátate y cierra con movilidad suave',
      equipment: EquipmentType.cardio,
    ),
  ];

  static List<GymExercise> byCategory(MuscleCategory category) {
    return all.where((e) => e.category == category).toList();
  }

  static List<GymExercise> byCategories(List<MuscleCategory> categories) {
    final selected = categories.toSet();
    return all.where((e) => selected.contains(e.category)).toList();
  }

  static GymExercise byId(String id) {
    return all.firstWhere(
      (e) => e.id == id,
      orElse: () => all.first,
    );
  }
}
