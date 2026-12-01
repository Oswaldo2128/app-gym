# MEMORY.md — estado vivo de AppGym

Actualizar este archivo cuando cambien decisiones de producto, arquitectura o pendientes importantes.

Última actualización: 2026-11-30 (rutina de hoy con temporizador)

## Onboarding rápido (agente)

1. Leer este archivo  
2. Leer [AGENTS.md](AGENTS.md)  
3. Si falta contexto histórico: [docs/HISTORIA.md](docs/HISTORIA.md)  
4. Si vas a tocar código: [docs/ARQUITECTURA.md](docs/ARQUITECTURA.md)  
5. Índice: [docs/README.md](docs/README.md)

## Resumen

App Flutter de temporizador de entrenamiento. Tema deportivo azul, UI en español.  
Repo: https://github.com/Oswaldo2128/app-gym · rama `main`.

**Estado del producto:** usable end-to-end (rutina de hoy lun–jue, personalizada con uno o más grupos o sin grupo, 4 sesiones definidas de lunes a jueves, workout con dos descansos, menú + inicio, sonidos). Sin persistencia ni backend. La web hermana es https://github.com/Oswaldo2128/gym-page.

## Decisiones tomadas

| Decisión | Detalle |
|----------|---------|
| Equipo de la personalizada | Peso corporal, banco plano, banco inclinado y dos mancuernas de 7 kg, solos o combinados. Sin barra ni liga. |
| Sin demos SVG | Quitadas; workout muestra nombres o “Ejercicio N”. |
| Personalizada | Pregunta grupo muscular; se pueden marcar uno o más. Sin grupo → sin dropdowns. |
| Presets | Plan 5. Lunes Upper A, martes Lower A, miércoles Upper B, jueves Lower B. Casa, ~60 min, lumbar sensible. Las superseries alternan la pareja y descansan al cerrarla. Si un lado tiene menos series, el otro termina solo. |
| Rutina de hoy | Lunes y miércoles: Push + brazos. Martes y jueves: Pierna + espalda + abdomen. ~50 min. El calentamiento y el enfriamiento usan `holdSeconds` y cuentan solos; la fuerza sigue con Aceptar. Mismos sonidos. Código en `today_workouts.dart`. |
| Descanso entre ejercicios | Muestra “Siguiente” con nombre, series y meta del próximo. |
| Reps | Por ejercicio (`WorkoutExerciseSlot.reps`). |
| Navegación | `GymScaffold`: drawer + Inicio siempre. |
| Sonidos | `assets/sounds/` start, rest_done, complete. Los wav van al tope de volumen y el reproductor en 1.0. |
| Defaults setup | 3 ejercicios · 5 series · 12 reps · 60s / 90s · máx 30. |
| Docs IA | `AGENTS.md`, `MEMORY.md`, `docs/*`, `.cursor/rules/appgym.mdc`. |

## Presets actuales

1. **Lunes · Upper A** — press de pecho + remo apoyado, press militar + jalón con banda, curl + extensión de tríceps con banda.
2. **Martes · Lower A** — goblet + dead bug, split squat + extensión de rodilla con banda, hip thrust con barra + pantorrillas.
3. **Miércoles · Upper B** — press inclinado + remo unilateral, flexiones inclinadas + laterales, face pull + curl martillo, y tríceps con banda solo.
4. **Jueves · Lower B** — hip thrust + bird dog, goblet a banco + curl femoral con banda, zancada atrás + pantorrillas.

## Catálogo de la personalizada

Peso corporal, banco plano, banco inclinado y dos mancuernas de 7 kg. En cada grupo, los primeros de la lista son los que salen por defecto:

- **Un grupo** → 3 ejercicios de ese grupo.
- **Varios grupos** → 1 ejercicio (el primero del catálogo) por grupo.

## Mapa mental de pantallas

```
Welcome
├── Hoy (lun/mié push, mar/jue pierna) → Workout → Done
├── CustomSessionMode
│   ├── Sí → Category (uno o más) → Setup(named) → Workout → Done
│   └── No → Setup(anonymous) → Workout → Done
└── PresetSessions → Workout → Done
```

## Remote / git

- `origin` → https://github.com/Oswaldo2128/app-gym.git  
- Rama: `main`  
- Entorno: Windows; a veces hace falta `required_permissions: all` en la shell del agente  
- `gh` puede no estar instalado; usar `git push`

## Pendientes / ideas (backlog)

- [x] Mejorar README del repo  
- [x] Documentación de contexto para IA (`docs/`)  
- [ ] Persistencia local de sesiones personalizadas del usuario  
- [ ] Build/release Android (keystore, icono final)  
- [ ] Historial de entrenamientos  
- [ ] (Opcional) pulir iconos / branding de launcher

## Notas operativas

- Preferir español en UI y respuestas al usuario.  
- Al añadir ejercicios: catálogo + presets si aplica + tests.  
- Rutas del drawer ↔ `AppRoutes` ↔ `main.dart`.  
- Web de prueba: `flutter run -d chrome --web-port=8080`.  
- Tests: `SoundService.enabled = false`.
