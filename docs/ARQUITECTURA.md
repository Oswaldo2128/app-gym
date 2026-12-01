# Arquitectura AppGym

## Capas

```
UI (screens + widgets)
        ↓
WorkoutSession (ChangeNotifier, timer, fases)
        ↓
WorkoutConfig + slots (inmutable por sesión)
        ↓
ExerciseCatalog / PresetSession (datos estáticos)
```

No hay persistencia ni red. Todo el estado de un entrenamiento vive en memoria en `WorkoutSession`.

## Modelos clave

### `GymExercise` (`exercise_catalog.dart`)

- `id`, `name`, `category`, `motion`, `cue`, `equipment`
- Categorías: pecho, espalda, pierna, hombro, brazo, core, cardio
- Equipo en uso: `bodyweight`, `dumbbells` (par de 7 kg), `benchDumbbells`, `benchBodyweight`, `inclineBenchDumbbells`, `inclineBenchBodyweight`, `dumbbellsBodyweight`, `cardio`
- El enum aún tiene barra y liga, pero el catálogo actual no los usa

### `WorkoutExerciseSlot` (`workout_config.dart`)

- `exerciseId`, `sets`, `reps` (reps por ejercicio)
- Opcionales, usados por las sesiones definidas y la rutina de hoy: `displayName`, `dose` (rango o tiempo), `restSeconds`, `restLabel`, `holdSeconds`, `blockLabel`, `cue`
- `holdSeconds` hace que esa parte se cuente sola. `isTimed` es verdadero cuando es mayor que 0. `restSeconds: 0` salta la pantalla de descanso.
- En modo anónimo el `exerciseId` es placeholder (no se muestra)

### `WorkoutConfig`

| Campo | Uso |
|-------|-----|
| `categories` | Uno o más grupos (placeholder de pecho si anónimo). `category` es el primero. `categoriesLabel` arma el texto. |
| `exercises` | Lista de slots |
| `repsPerSet` | Resumen / default global (setup aplica a slots) |
| `restBetweenSetsSeconds` | Descanso intra-ejercicio si el slot no trae `restSeconds` |
| `restBetweenExercisesSeconds` | Descanso al cambiar de ejercicio si el slot no trae `restSeconds` |
| `sessionTitle` | Título opcional (presets / anónimo) |
| `namedExercises` | `true` = mostrar nombres; `false` = “Ejercicio N” |

### `WorkoutSession` (`workout_session.dart`)

Fases (`WorkoutPhase`):

1. `active` — usuario hace la serie, o corre un bloque con `holdSeconds`
2. `restBetweenSets` — timer; luego `currentSet++`
3. `restBetweenExercises` — timer; luego siguiente ejercicio, set = 1
4. `completed` — navega a `DoneScreen`

Si el slot activo tiene `holdSeconds`, la fase `active` también cuenta atrás (`isHolding`). Al llegar a cero se completa ese paso y suena el mismo aviso que al terminar un descanso. Pausar, saltar y reiniciar valen tanto en el descanso como en esos bloques.

Acciones: `completeSet`, `skipRest`, `restartRest`, `togglePause`, `abandon`.

### Rutina de hoy (`today_workouts.dart`)

`todayKind` mira el día local: lunes y miércoles devuelven push; martes y jueves, lower; el resto, null. `todayWorkout` arma el `WorkoutConfig` de 50 minutos. El inicio solo muestra la tarjeta cuando hay rutina.

### `PresetSession` (`preset_sessions.dart`)

Lista estática `PresetSession.all`: lunes a jueves (Superior A, Inferior A, Superior B, Inferior B). Cada ejercicio lleva su rango y su descanso. `supersetId` alterna dos ejercicios antes de ese descanso.

## Navegación

Rutas nombradas (`AppRoutes` en `gym_scaffold.dart`):

| Ruta | Pantalla |
|------|----------|
| `/` | `WelcomeScreen` |
| `/custom-session` | `CustomSessionModeScreen` |
| `/preset-sessions` | `PresetSessionsScreen` |

El resto se apila con `Navigator.push` / `PageRouteBuilder` (category, setup, workout, done).

`DoneScreen` usa `pushReplacement` desde workout. “Nuevo entrenamiento” / Inicio: `popUntil` first.

### Shell UI

`GymScaffold`:

- `drawer: GymDrawer`
- actions: atrás (si aplica) + home
- `confirmBeforeLeave` en workout

## Pantallas

| Archivo | Rol |
|---------|-----|
| `welcome_screen.dart` | Rutina de hoy (lun–jue) y dos CTAs |
| `custom_session_mode_screen.dart` | ¿Grupo muscular? |
| `category_screen.dart` | Grid de grupos, selección múltiple |
| `setup_screen.dart` | Config (named o anonymous) |
| `preset_sessions_screen.dart` | Lista de presets, o aviso si no hay |
| `workout_screen.dart` | Fase activa + timer |
| `done_screen.dart` | Resumen |

## Widgets / servicios

- `ValueStepper` — enteros con ± y campo de texto  
- `TimerRing`, `BigStat`, `SectionLabel`  
- `SoundService` — `start.wav`, `rest_done.wav`, `complete.wav`; `enabled = false` en tests  
- Tema: `AppTheme.dark()`, acento `AppColors.lime` (= azul `#3BA4FF`)

## Tests

- `test/workout_session_test.dart` — avance de fases y restart de descanso  
- `test/widget_test.dart` — welcome → personalizada / presets / sin grupo  

## Dónde tocar para tareas comunes

| Quiero… | Archivo(s) |
|---------|------------|
| Añadir ejercicio al catálogo | `exercise_catalog.dart` |
| Cambiar un preset | `preset_sessions.dart` |
| Cambiar lógica de descanso/series | `workout_session.dart` |
| Cambiar copy de setup | `setup_screen.dart` |
| Menú / Inicio | `gym_scaffold.dart` |
| Tema / colores | `app_theme.dart` |
