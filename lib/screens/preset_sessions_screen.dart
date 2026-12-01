import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/preset_sessions.dart';
import '../models/workout_config.dart';
import '../theme/app_theme.dart';
import '../widgets/gym_scaffold.dart';
import 'workout_screen.dart';

class PresetSessionsScreen extends StatelessWidget {
  const PresetSessionsScreen({super.key});

  void _start(BuildContext context, PresetSession preset) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            WorkoutScreen(config: preset.config),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween(begin: 0.96, end: 1.0).animate(animation),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (PresetSession.all.isEmpty) {
      return GymScaffold(
        title: 'SESIONES DEFINIDAS',
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Text(
              'No hay sesiones definidas por ahora.',
              style: GoogleFonts.barlow(
                color: AppColors.muted,
                fontSize: 18,
                height: 1.4,
              ),
            ),
          ),
        ),
      );
    }

    return GymScaffold(
      title: 'SESIONES DEFINIDAS',
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          itemCount: PresetSession.all.length,
          separatorBuilder: (_, _) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final preset = PresetSession.all[index];
            return _PresetCard(
              preset: preset,
              onStart: () => _start(context, preset),
            );
          },
        ),
      ),
    );
  }
}

class _PresetCard extends StatelessWidget {
  const _PresetCard({required this.preset, required this.onStart});

  final PresetSession preset;
  final VoidCallback onStart;

  String _exerciseDetail(WorkoutExerciseSlot slot) {
    final rest = slot.restLabel;
    if (rest == null || rest == '—') return slot.volumeText;
    return '${slot.volumeText} · descanso $rest';
  }

  List<({String title, String detail})> _rows(WorkoutConfig config) {
    final rows = <({String title, String detail})>[];
    var index = 0;
    while (index < config.exercises.length) {
      final slot = config.exercises[index];
      final id = slot.supersetId;
      if (id == null) {
        rows.add((title: slot.label, detail: _exerciseDetail(slot)));
        index++;
        continue;
      }
      final members = <WorkoutExerciseSlot>[slot];
      var next = index + 1;
      while (next < config.exercises.length &&
          config.exercises[next].supersetId == id) {
        members.add(config.exercises[next]);
        next++;
      }
      final sameDose = members.every(
        (item) =>
            item.dose == members.first.dose &&
            item.sets == members.first.sets &&
            item.load == members.first.load,
      );
      final volume = sameDose
          ? '${members.first.sets} x ${members.first.dose} cada uno'
          : members.map((item) => item.volumeText).join(' / ');
      final rest = members.last.restLabel;
      final detail = rest == null || rest == '—'
          ? volume
          : '$volume · descanso $rest';
      rows.add((
        title: 'Superserie: ${members.map((item) => item.label).join(' + ')}',
        detail: detail,
      ));
      index = next;
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final config = preset.config;
    return Material(
      color: AppColors.graphite,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onStart,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                preset.title.toUpperCase(),
                style: GoogleFonts.oswald(
                  color: AppColors.lime,
                  fontSize: 18,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                preset.subtitle,
                style: GoogleFonts.oswald(
                  color: AppColors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              for (final row in _rows(config).indexed) ...[
                if (row.$1 > 0) const SizedBox(height: 10),
                Text(
                  '${row.$1 + 1}. ${row.$2.title}',
                  style: GoogleFonts.barlow(
                    color: AppColors.white,
                    fontSize: 15,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  row.$2.detail,
                  style: GoogleFonts.barlow(
                    color: AppColors.muted,
                    fontSize: 14,
                    height: 1.3,
                  ),
                ),
              ],
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'INICIAR →',
                  style: GoogleFonts.oswald(
                    color: AppColors.lime,
                    fontSize: 15,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
