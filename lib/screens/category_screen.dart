import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/exercise_catalog.dart';
import '../theme/app_theme.dart';
import '../widgets/gym_scaffold.dart';
import 'setup_screen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final Set<MuscleCategory> _selected = {};

  void _toggle(MuscleCategory category) {
    setState(() {
      if (!_selected.add(category)) _selected.remove(category);
    });
  }

  void _openSetup() {
    final categories =
        MuscleCategory.values.where(_selected.contains).toList();
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => SetupScreen(
          categories: categories,
          namedExercises: true,
        ),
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
    final canContinue = _selected.isNotEmpty;
    return GymScaffold(
      title: '¿QUÉ ENTRENAS?',
      bottom: ElevatedButton(
        onPressed: canContinue ? _openSetup : null,
        child: const Text('CONTINUAR'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Elige uno o más grupos',
                style: GoogleFonts.oswald(
                  color: AppColors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Peso corporal, banco plano, banco inclinado o mancuernas de 7 kg. '
                'Luego configuras cada ejercicio.',
                style: GoogleFonts.barlow(
                  color: AppColors.muted,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final columns = width >= 1000
                        ? 4
                        : width >= 680
                            ? 3
                            : 2;
                    final aspect = columns >= 4
                        ? 1.35
                        : columns == 3
                            ? 1.2
                            : 1.15;
                    return GridView.builder(
                      itemCount: MuscleCategory.values.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: aspect,
                      ),
                      itemBuilder: (context, index) {
                        final category = MuscleCategory.values[index];
                        return _CategoryTile(
                          category: category,
                          selected: _selected.contains(category),
                          onTap: () => _toggle(category),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final MuscleCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? AppColors.lime : Colors.transparent,
          width: 2,
        ),
      ),
      child: Material(
        color: AppColors.graphite,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(category.icon, color: AppColors.lime, size: 34),
                    const Spacer(),
                    if (selected)
                      const Icon(Icons.check_circle, color: AppColors.lime),
                  ],
                ),
                const Spacer(),
                Text(
                  category.label.toUpperCase(),
                  style: GoogleFonts.oswald(
                    color: AppColors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  category.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.barlow(
                    color: AppColors.muted,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
