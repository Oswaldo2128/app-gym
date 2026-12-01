# AppGym

Temporizador de entrenamiento en Flutter: series, repeticiones y descansos en un solo flujo. Interfaz en español, pensada para Android (también corre en web).

**Repo:** [github.com/Oswaldo2128/app-gym](https://github.com/Oswaldo2128/app-gym)

## Qué hace

- Eliges la **rutina de hoy**, una **sesión personalizada** o una de las **4 sesiones definidas** (lunes a jueves).
- En cada serie tocas **Aceptar** cuando terminas; arranca el descanso.
- El calentamiento y el enfriamiento de la rutina de hoy se cuentan solos, con el mismo sonido que el descanso.
- Hay dos tipos de descanso: **entre series** y **entre ejercicios**.
- Menú lateral e **Inicio** disponibles en cualquier pantalla.

Equipamiento del catálogo: **peso corporal**, **banco plano**, **banco inclinado**, **mancuernas**, **banda**, **kettlebell** y **barra**. El cardio no pide peso.

## Rutina de hoy

Aparece en el inicio, arriba de las otras dos opciones, solo estos días:

| Día | Rutina |
|-----|--------|
| Lunes y miércoles | Push + brazos |
| Martes y jueves | Pierna + espalda + abdomen |

Son unos 50 minutos. **Empezar** entra directo al entrenamiento. Cada paso del calentamiento y del enfriamiento tiene su cuenta atrás (puedes pausar, saltar o reiniciar). En la fuerza sigues con **Aceptar** y el descanso del ejercicio. Los sonidos son los mismos que en el resto de sesiones: inicio, fin de tiempo y sesión completada.

La página web hermana está en [github.com/Oswaldo2128/gym-page](https://github.com/Oswaldo2128/gym-page).

## Sesiones definidas

| Día | Sesión |
|-----|--------|
| Lunes | Upper A · fuerza de torso |
| Martes | Lower A · cuádriceps y glúteos |
| Miércoles | Upper B · hipertrofia |
| Jueves | Lower B · femorales y glúteos |

Cada ejercicio trae sus series, su rango y su descanso. Si el descanso es un rango, el temporizador usa el valor más alto. En una superserie se alternan los dos ejercicios y el descanso corre al terminar la pareja.

## Sesión personalizada

1. ¿Quieres elegir **grupo muscular**?
2. **Sí** → marcas uno o más (pecho, espalda, pierna, hombro, brazo, core o cardio) → eliges ejercicios del catálogo y series. Con un solo grupo salen 3 ejercicios; con varios, uno de cada grupo.
3. **No** → solo defines cantidad de ejercicios, series, reps y descansos; en la sesión verás “Ejercicio 1”, “Serie X”, etc.

Valores típicos al configurar: hasta **30** ejercicios, **30** series por ejercicio, reps y descansos ajustables.

## Requisitos

- [Flutter](https://docs.flutter.dev/get-started/install) (SDK compatible con `sdk: ^3.13.5` en `pubspec.yaml`)
- Chrome (para web) o un dispositivo/emulador Android

## Cómo correr

```bash
git clone https://github.com/Oswaldo2128/app-gym.git
cd app-gym
flutter pub get
flutter run -d chrome --web-port=8080   # web
# o
flutter run -d android                  # Android
```

### Calidad

```bash
flutter analyze
flutter test
```

## Estructura del proyecto

```
lib/
  main.dart              # app + rutas
  models/                # catálogo, config, sesión, presets, rutina de hoy
  screens/               # welcome, setup, workout, done, etc.
  widgets/               # GymScaffold, steppers, timer
  services/              # sonidos
  theme/                 # colores y tipografía
assets/sounds/           # start, rest_done, complete
test/
```

## Stack

| Pieza | Uso |
|-------|-----|
| Flutter / Dart | App |
| `google_fonts` | Oswald + Barlow |
| `audioplayers` | Sonidos de inicio, fin de descanso y completado |

Sin backend ni autenticación: todo corre en el cliente.

## Desarrollo con IA

Para retomar contexto (humano o agente):

| Doc | Contenido |
|-----|-----------|
| [`MEMORY.md`](MEMORY.md) | Estado actual, decisiones, backlog |
| [`AGENTS.md`](AGENTS.md) | Reglas de trabajo del agente |
| [`docs/`](docs/README.md) | Historia + arquitectura |

Orden sugerido: **MEMORY → AGENTS → docs/HISTORIA → docs/ARQUITECTURA**.

## Licencia

Uso privado del autor del repositorio salvo que se indique lo contrario.
