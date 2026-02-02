import 'package:anyfeast/features/health_setup/screens/diet_plan_page.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:anyfeast/core/theme/app_colors.dart';
import 'package:anyfeast/core/theme/app_text_styles.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';
import 'package:anyfeast/features/health_setup/widgets/health_setup_wrapper.dart';
import 'package:anyfeast/features/health_setup/widgets/health_continue_button.dart';
import 'package:anyfeast/core/utils/page_transitions.dart';

// ─────────────────────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────────────────────
enum LosePace {
  slow(
    'Slow & Steady',
    '0.25 kg / week – sustainable',
    'assets/slow.json',
    false,
  ),
  moderate(
    'Moderate',
    '0.5 kg / week – faster results',
    'assets/moderate.json',
    true,
  );

  final String title;
  final String subtitle;
  final String lottiePath;
  final bool isRecommended;

  const LosePace(
    this.title,
    this.subtitle,
    this.lottiePath,
    this.isRecommended,
  );
}

// ─────────────────────────────────────────────────────────────
// PAGE
// ─────────────────────────────────────────────────────────────
/// Lose Pace Selection Page – Step 5 of 12
class LosePacePage extends StatefulWidget {
  const LosePacePage({super.key});

  @override
  State<LosePacePage> createState() => _LosePacePageState();
}

class _LosePacePageState extends State<LosePacePage>
    with TickerProviderStateMixin {
  LosePace? _selected;

  final Map<LosePace, AnimationController> _controllers = {};

  // ── same blank-frame skip strategy as PrimaryGoalPage ──
  // Tune per-animation if one needs more or less skip.
  static const double _skipStart = 0.08;

  double _idleValue(LosePace pace) => _skipStart;

  AnimationController _controllerFor(LosePace pace) {
    return _controllers.putIfAbsent(
      pace,
      () => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1800),
      )..value = _idleValue(pace),
    );
  }

  void _select(LosePace pace) {
    if (_selected == pace) return;
    setState(() {
      if (_selected != null) {
        _controllers[_selected!]?.value = _idleValue(_selected!);
      }
      _selected = pace;
    });
    _controllerFor(pace).forward(from: _idleValue(pace));
  }

  @override
  void dispose() {
    for (final c in _controllers.values) c.dispose();
    super.dispose();
  }

  void _handleContinue() {
    if (_selected != null) {
      print('Selected pace: ${_selected!.name}');
      navigateWithSlide(context, const DietPlanPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return HealthSetupWrapper(
      currentStep: 5,
      title: 'How fast do you want to lose?',
      subtitle: 'Pick a pace that keeps your\njourney safe and effective.',
      child: Column(
        children: [
          const Spacer(),

          Column(
            children: LosePace.values
                .map(
                  (pace) => _PaceCard(
                    pace: pace,
                    isSelected: _selected == pace,
                    controller: _controllerFor(pace),
                    onTap: () => _select(pace),
                  ),
                )
                .toList(),
          ),

          const Spacer(),

          HealthContinueButton(
            isEnabled: _selected != null,
            onPressed: _handleContinue,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// PACE CARD
// Identical structure to _GoalCard in primary_goal_page.dart.
// Only addition: an optional "Recommended" badge on the title row.
// ─────────────────────────────────────────────────────────────
class _PaceCard extends StatelessWidget {
  final LosePace pace;
  final bool isSelected;
  final AnimationController controller;
  final VoidCallback onTap;

  const _PaceCard({
    super.key,
    required this.pace,
    required this.isSelected,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: HealthSpacing.gapSmall),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
          height: 88,
          decoration: BoxDecoration(
            color: isSelected
                ? HealthColors.primaryRed.withOpacity(0.06)
                : HealthColors.cardBackground,
            borderRadius: BorderRadius.circular(HealthSpacing.radiusMedium),
            border: Border.all(
              color: isSelected
                  ? HealthColors.primaryRed
                  : HealthColors.textSecondary.withOpacity(0.18),
              width: 2,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: HealthColors.primaryRed.withOpacity(0.12),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: HealthColors.shadowLight,
                      blurRadius: HealthSpacing.blurLight,
                      offset: const Offset(0, HealthSpacing.shadowOffsetY),
                    ),
                  ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── lottie ──
              const SizedBox(width: 16),
              SizedBox(
                width: 52,
                height: 52,
                child: Lottie.asset(
                  pace.lottiePath,
                  controller: controller,
                  fit: BoxFit.contain,
                  repeat: false,
                ),
              ),

              // ── title row + subtitle ──
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // title + optional badge on the same line
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          pace.title,
                          style: HealthTextStyles.bodyText.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? HealthColors.primaryRed
                                : HealthColors.textPrimary,
                          ),
                        ),
                        if (pace.isRecommended) ...[
                          const SizedBox(width: 8),
                          _RecommendedBadge(active: isSelected),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pace.subtitle,
                      style: HealthTextStyles.bodyTextSecondary.copyWith(
                        fontSize: 12,
                        color: HealthColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // ── selection indicator ──
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? HealthColors.primaryRed
                      : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? HealthColors.primaryRed
                        : HealthColors.textSecondary.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? const Icon(
                        Icons.check_rounded,
                        size: 15,
                        color: Colors.white,
                      )
                    : null,
              ),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// RECOMMENDED BADGE
// Small rounded pill that animates its colours based on whether
// its parent card is selected or not.
// ─────────────────────────────────────────────────────────────
class _RecommendedBadge extends StatelessWidget {
  final bool active;

  const _RecommendedBadge({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: active
            ? HealthColors.primaryRed
            : HealthColors.primaryRed.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Recommended',
        style: HealthTextStyles.bodyText.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: active ? Colors.white : HealthColors.primaryRed,
        ),
      ),
    );
  }
}
