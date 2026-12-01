import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/today_workouts.dart';
import '../theme/app_theme.dart';
import '../widgets/gym_scaffold.dart';
import 'custom_session_mode_screen.dart';
import 'preset_sessions_screen.dart';
import 'workout_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(Widget screen) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.04, 0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GymScaffold(
      showBack: false,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final today = todayKind();
            return FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(28, 8, 28, 28),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 36,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(
                          children: [
                            const SizedBox(height: 28),
                            Text(
                              'APPGYM',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.oswald(
                                color: AppColors.lime,
                                fontSize: 64,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 6,
                                height: 1,
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              'Entrena con ritmo',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.oswald(
                                color: AppColors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Crea tu sesión o elige una ya definida.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.barlow(
                                color: AppColors.muted,
                                fontSize: 17,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (today != null) ...[
                              _TodayCard(
                                kind: today,
                                onStart: () => _goTo(
                                  WorkoutScreen(config: todayWorkout(today)),
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                            ElevatedButton(
                              onPressed: () =>
                                  _goTo(const CustomSessionModeScreen()),
                              child: const Text('SESIÓN PERSONALIZADA'),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton(
                              onPressed: () =>
                                  _goTo(const PresetSessionsScreen()),
                              child: const Text('SESIONES DEFINIDAS'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.kind, required this.onStart});

  final TodayKind kind;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final push = kind == TodayKind.push;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.lime.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lime),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'HOY',
              style: GoogleFonts.oswald(
                color: AppColors.lime,
                fontSize: 13,
                letterSpacing: 1.6,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              push
                  ? 'Rutina de hoy – Push + brazos'
                  : 'Rutina de hoy – Pierna + Espalda + Abdomen',
              style: GoogleFonts.oswald(
                color: AppColors.white,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              push
                  ? '50 minutos de hipertrofia, nivel intermedio. El calentamiento y el enfriamiento corren con temporizador.'
                  : '50 minutos de hipertrofia y fuerza, nivel intermedio. El calentamiento y el enfriamiento corren con temporizador.',
              style: GoogleFonts.barlow(
                color: AppColors.muted,
                fontSize: 15,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: onStart,
              child: const Text('EMPEZAR'),
            ),
          ],
        ),
      ),
    );
  }
}
