# MEMORY.md — estado vivo de AppGym

Actualizar este archivo cuando cambien decisiones de producto, arquitectura o pendientes importantes.

Última actualización: 2026-11-04 (varios grupos y catálogo de 7 kg; presets vacíos)

## Onboarding rápido (agente)

1. Leer este archivo  
2. Leer [AGENTS.md](AGENTS.md)  
3. Si falta contexto histórico: [docs/HISTORIA.md](docs/HISTORIA.md)  
4. Si vas a tocar código: [docs/ARQUITECTURA.md](docs/ARQUITECTURA.md)  
5. Índice: [docs/README.md](docs/README.md)

## Resumen

App Flutter de temporizador de entrenamiento. Tema deportivo azul, UI en español.  
Repo: https://github.com/Oswaldo2128/app-gym · rama `main`.

**Estado del producto:** usable end-to-end (personalizada con uno o más grupos, o sin grupo; 4 sesiones definidas de lunes a jueves; workout con dos descansos, menú + inicio, sonidos). Sin persistencia ni backend.

## Decisiones tomadas

| Decisión | Detalle |
|----------|---------|
| Equipo de la personalizada | Peso corporal, banco plano, banco inclinado y dos mancuernas de 7 kg, solos o combinados. Sin barra ni liga. |
| Sin demos SVG | Quitadas; workout muestra nombres o “Ejercicio N”. |
| Personalizada | Pregunta grupo muscular; se pueden marcar uno o más. Sin grupo → sin dropdowns. |
| Presets | Lunes Superior A, martes Inferior A, miércoles Superior B, jueves Inferior B. Cada ejercicio trae su descanso; si es un rango, el temporizador usa el valor alto. Las superseries alternan los dos ejercicios y descansan al cerrar la pareja. |
| Descanso entre ejercicios | Muestra “Siguiente” con nombre, series y meta del próximo. |
| Reps | Por ejercicio (`WorkoutExerciseSlot.reps`). |
| Navegación | `GymScaffold`: drawer + Inicio siempre. |
| Sonidos | `assets/sounds/` start, rest_done, complete. Los wav van al tope de volumen y el reproductor en 1.0. |
| Defaults setup | 3 ejercicios · 5 series · 12 reps · 60s / 90s · máx 30. |
| Docs IA | `AGENTS.md`, `MEMORY.md`, `docs/*`, `.cursor/rules/appgym.mdc`. |

## Presets actuales

1. **Lunes · Superior A** — press inclinado 30°, remo a una mano, flexiones con pies en banco, press militar, laterales, superserie de tríceps y curl alternado.
2. **Martes · Inferior A** — goblet, zancada inversa, step-up, puente en banco, talones a una pierna, sentadilla en pared, dead bug.
3. **Miércoles · Superior B** — remo apoyado, press plano, pájaros, rotación externa y dos superseries de bíceps y tríceps.
4. **Jueves · Inferior B** — búlgara, hip thrust a una pierna, B-stance, curl femoral con toalla, sumo, hollow hold, plancha lateral.

## Catálogo de la personalizada

Peso corporal, banco plano, banco inclinado y dos mancuernas de 7 kg. En cada grupo, los primeros de la lista son los que salen por defecto:

- **Un grupo** → 3 ejercicios de ese grupo.
- **Varios grupos** → 1 ejercicio (el primero del catálogo) por grupo.

## Mapa mental de pantallas

```
Welcome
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
