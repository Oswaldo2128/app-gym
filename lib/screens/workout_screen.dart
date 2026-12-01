import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/workout_config.dart';
import '../models/workout_session.dart';
import '../services/sound_service.dart';
import '../theme/app_theme.dart';
import '../widgets/gym_scaffold.dart';
import '../widgets/workout_widgets.dart';
import 'done_screen.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key, required this.config});

  final WorkoutConfig config;

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  late final WorkoutSession _session;

  @override
  void initState() {
    super.initState();
    _session = WorkoutSession(widget.config);
    _session.addListener(_onSessionChanged);
    SoundService.instance.playStart();
  }

  void _onSessionChanged() {
    if (!mounted) return;
    if (_session.isCompleted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              DoneScreen(config: widget.config),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
      return;
    }
    setState(() {});
  }

  Future<bool> _confirmLeave() async {
    final leave = await confirmLeaveWorkout(context);
    if (leave) _session.abandon();
    return leave;
  }

  @override
  void dispose() {
    _session.removeListener(_onSessionChanged);
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = _session;
    final named = widget.config.namedExercises;

    return GymScaffold(
      title: session.phaseLabel.toUpperCase(),
      confirmBeforeLeave: _confirmLeave,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            children: [
              if (!session.isResting && !session.isHolding && named)
                Text(
                  widget.config
                      .exercises[session.currentExerciseIndex]
                      .label
                      .toUpperCase(),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.oswald(
                    color: AppColors.lime,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                )
              else if (session.isResting)
                _RestHeading(config: widget.config, session: session),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      scale: Tween(begin: 0.94, end: 1.0).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: session.isHolding
                    ? _HoldPhase(
                        key: ValueKey(
                          'hold-${session.exerciseNumber}',
                        ),
                        slot: widget.config
                            .exercises[session.currentExerciseIndex],
                        progress: session.restProgress,
                        timeText: formatMmSs(session.remainingSeconds),
                        paused: session.isPaused,
                      )
                    : session.isResting
                    ? TimerRing(
                        key: ValueKey(
                          'rest-${session.destinationExerciseIndex}-${session.destinationSet}',
                        ),
                        progress: session.restProgress,
                        label: 'Descanso',
                        timeText: formatMmSs(session.remainingSeconds),
                      )
                    : _ActivePhase(
                        key: ValueKey(
                          'active-${session.exerciseNumber}-${session.currentSet}',
                        ),
                        exerciseName: named
                            ? widget.config
                                .exercises[session.currentExerciseIndex]
                                .label
                            : null,
                        exerciseNumber: session.exerciseNumber,
                        exerciseCount: session.exerciseCount,
                        set: session.currentSet,
                        setCount: session.setsForCurrent,
                        target: widget.config
                            .exercises[session.currentExerciseIndex]
                            .workTarget,
                        load: widget.config
                            .exercises[session.currentExerciseIndex]
                            .load,
                        cue: widget.config
                            .exercises[session.currentExerciseIndex]
                            .cue,
                        blockLabel: widget.config
                            .exercises[session.currentExerciseIndex]
                            .blockLabel,
                        superset: widget.config
                                .exercises[session.currentExerciseIndex]
                                .supersetId !=
                            null,
                      ),
              ),
              if (session.isHolding &&
                  session.currentExerciseIndex + 1 <
                      session.exerciseCount) ...[
                const SizedBox(height: 16),
                _NextExercisePreview(
                  named: named,
                  nextNumber: session.exerciseNumber + 1,
                  total: session.exerciseCount,
                  slot: widget
                      .config.exercises[session.currentExerciseIndex + 1],
                ),
              ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (session.isCounting) ...[
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: session.togglePause,
                        icon: Icon(
                          session.isPaused ? Icons.play_arrow : Icons.pause,
                        ),
                        label: Text(
                          session.isPaused ? 'Reanudar' : 'Pausar',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: session.skipRest,
                        icon: const Icon(Icons.skip_next),
                        label: const Text('Saltar'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: session.restartRest,
                  icon: const Icon(Icons.restart_alt),
                  label: Text(
                    session.isHolding
                        ? 'Reiniciar tiempo'
                        : 'Reiniciar descanso',
                  ),
                ),
              ] else ...[
                ElevatedButton(
                  onPressed: session.completeSet,
                  child: const Text('ACEPTAR'),
                ),
                const SizedBox(height: 10),
                Text(
                  'Toca Aceptar cuando termines la serie',
                  style: GoogleFonts.barlow(
                    color: AppColors.muted,
                    fontSize: 14,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RestHeading extends StatelessWidget {
  const _RestHeading({required this.config, required this.session});

  final WorkoutConfig config;
  final WorkoutSession session;

  @override
  Widget build(BuildContext context) {
    final index = session.destinationExerciseIndex;
    if (index < 0 || index >= config.exerciseCount) {
      return const SizedBox.shrink();
    }
    final slot = config.exercises[index];
    final returning =
        slot.supersetId != null && index < session.currentExerciseIndex;
    final kicker = returning
        ? 'Superserie · siguiente ronda'
        : session.phase == WorkoutPhase.restBetweenExercises
        ? 'Siguiente ejercicio'
        : 'Siguiente serie';
    final title = config.namedExercises ? slot.label : 'Ejercicio ${index + 1}';

    return Column(
      children: [
        Text(
          kicker.toUpperCase(),
          textAlign: TextAlign.center,
          style: GoogleFonts.oswald(
            color: AppColors.lime,
            fontSize: 14,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.oswald(
            color: AppColors.white,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          slot.isTimed
              ? slot.blockLabel ?? 'Tiempo'
              : 'Serie ${session.destinationSet} de ${slot.sets} · ${slot.workTarget}',
          textAlign: TextAlign.center,
          style: GoogleFonts.barlow(
            color: AppColors.muted,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ActivePhase extends StatelessWidget {
  const _ActivePhase({
    super.key,
    required this.exerciseName,
    required this.exerciseNumber,
    required this.exerciseCount,
    required this.set,
    required this.setCount,
    required this.target,
    this.load,
    this.cue,
    this.blockLabel,
    this.superset = false,
  });

  final String? exerciseName;
  final int exerciseNumber;
  final int exerciseCount;
  final int set;
  final int setCount;
  final String target;
  final String? load;
  final String? cue;
  final String? blockLabel;
  final bool superset;

  @override
  Widget build(BuildContext context) {
    final title = exerciseName ?? 'Ejercicio $exerciseNumber';

    return Column(
      children: [
        if (blockLabel != null) ...[
          Text(
            blockLabel!.toUpperCase(),
            textAlign: TextAlign.center,
            style: GoogleFonts.oswald(
              color: AppColors.lime,
              fontSize: 14,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
        ],
        if (superset) ...[
          Text(
            'SUPERSERIE',
            textAlign: TextAlign.center,
            style: GoogleFonts.oswald(
              color: AppColors.lime,
              fontSize: 14,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
        ],
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.oswald(
            color: AppColors.white,
            fontSize: 32,
            fontWeight: FontWeight.w700,
            height: 1.1,
          ),
        ),
        if (exerciseName != null) ...[
          const SizedBox(height: 16),
          Text(
            'Ejercicio $exerciseNumber de $exerciseCount',
            textAlign: TextAlign.center,
            style: GoogleFonts.oswald(
              color: AppColors.lime,
              fontSize: 16,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
        ] else ...[
          const SizedBox(height: 10),
          Text(
            'de $exerciseCount',
            textAlign: TextAlign.center,
            style: GoogleFonts.oswald(
              color: AppColors.lime,
              fontSize: 16,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        const SizedBox(height: 6),
        Text(
          'Serie $set de $setCount · $target',
          textAlign: TextAlign.center,
          style: GoogleFonts.oswald(
            color: AppColors.white,
            fontSize: 26,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
        if (load != null) ...[
          const SizedBox(height: 8),
          Text(
            load!,
            textAlign: TextAlign.center,
            style: GoogleFonts.oswald(
              color: AppColors.lime,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        if (cue != null && cue!.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            cue!,
            textAlign: TextAlign.center,
            style: GoogleFonts.barlow(
              color: AppColors.muted,
              fontSize: 15,
              height: 1.35,
            ),
          ),
        ],
      ],
    );
  }
}

class _HoldPhase extends StatelessWidget {
  const _HoldPhase({
    super.key,
    required this.slot,
    required this.progress,
    required this.timeText,
    required this.paused,
  });

  final WorkoutExerciseSlot slot;
  final double progress;
  final String timeText;
  final bool paused;

  @override
  Widget build(BuildContext context) {
    final block = slot.blockLabel ?? 'Tiempo';
    return Column(
      children: [
        Text(
          block.toUpperCase(),
          textAlign: TextAlign.center,
          style: GoogleFonts.oswald(
            color: AppColors.lime,
            fontSize: 14,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          slot.label,
          textAlign: TextAlign.center,
          style: GoogleFonts.oswald(
            color: AppColors.white,
            fontSize: 32,
            fontWeight: FontWeight.w700,
            height: 1.05,
          ),
        ),
        if (slot.cue != null && slot.cue!.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            slot.cue!,
            textAlign: TextAlign.center,
            style: GoogleFonts.barlow(
              color: AppColors.muted,
              fontSize: 15,
              height: 1.35,
            ),
          ),
        ],
        const SizedBox(height: 12),
        TimerRing(
          progress: progress,
          label: paused ? 'En pausa' : block,
          timeText: timeText,
        ),
      ],
    );
  }
}

class _NextExercisePreview extends StatelessWidget {
  const _NextExercisePreview({
    required this.named,
    required this.nextNumber,
    required this.total,
    required this.slot,
  });

  final bool named;
  final int nextNumber;
  final int total;
  final WorkoutExerciseSlot slot;

  @override
  Widget build(BuildContext context) {
    final title = named ? slot.label : 'Ejercicio $nextNumber';

    return Column(
      children: [
        Text(
          'SIGUIENTE',
          textAlign: TextAlign.center,
          style: GoogleFonts.oswald(
            color: AppColors.lime,
            fontSize: 14,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.oswald(
            color: AppColors.white,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          slot.isTimed
              ? '${slot.blockLabel ?? 'Tiempo'} · ${slot.workTarget}'
              : named
              ? 'Ejercicio $nextNumber de $total · ${slot.sets} series · ${slot.workTarget}'
              : 'Ejercicio $nextNumber de $total · ${slot.sets} series',
          textAlign: TextAlign.center,
          style: GoogleFonts.barlow(
            color: AppColors.muted,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
