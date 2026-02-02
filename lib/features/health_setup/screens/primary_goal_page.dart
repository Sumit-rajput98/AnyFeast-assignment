import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:ionicons/ionicons.dart';
import 'package:anyfeast/core/theme/app_colors.dart';
import 'package:anyfeast/core/theme/app_text_styles.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';
import 'package:anyfeast/features/health_setup/widgets/health_setup_wrapper.dart';
import 'package:anyfeast/features/health_setup/widgets/health_continue_button.dart';
import 'package:anyfeast/core/utils/page_transitions.dart';

import 'target_weight_page.dart';

enum WeightGoal {
  lose(
    'Lose Weight',
    'assets/lose.json',
    'Burn calories & shed extra mass',
    Ionicons.trending_down,
  ),
  maintain(
    'Maintain Weight',
    'assets/maintain.json',
    'Keep your current healthy balance',
    Ionicons.remove,
  ),
  gain(
    'Gain Weight',
    'assets/gain.json',
    'Build up and reach your ideal weight',
    Ionicons.trending_up,
  );

  final String title;
  final String lottiePath;
  final String subtitle;
  final IconData icon;

  const WeightGoal(this.title, this.lottiePath, this.subtitle, this.icon);
}

class PrimaryGoalPage extends StatefulWidget {
  const PrimaryGoalPage({super.key});

  @override
  State<PrimaryGoalPage> createState() => _PrimaryGoalPageState();
}

class _PrimaryGoalPageState extends State<PrimaryGoalPage>
    with TickerProviderStateMixin {
  WeightGoal? _selected;

  // one AnimationController per goal, created lazily & cached
  final Map<WeightGoal, AnimationController> _controllers = {};

  AnimationController _controllerFor(WeightGoal goal) {
    return _controllers.putIfAbsent(
      goal,
      () => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1800),
      )..value = 0.8, // start frozen at frame 0
    );
  }

  void _select(WeightGoal goal) {
    if (_selected == goal) return;
    setState(() {
      if (_selected != null) {
        _controllers[_selected!]?.reset();
      }
      _selected = goal;
    });
    // play the newly selected one
    _controllerFor(goal).forward(from: 0);
  }

  @override
  void dispose() {
    for (final c in _controllers.values) c.dispose();
    super.dispose();
  }

  void _handleContinue() {
    if (_selected != null) {
      print('Selected goal: ${_selected!.name}');
      navigateWithSlide(context, const TargetWeightPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return HealthSetupWrapper(
      currentStep: 3,
      title: 'What is your primary goal?',
      subtitle: 'Choose the goal that best fits\nwhat you want to achieve.',
      child: Column(
        children: [
          const Spacer(),

          // ── three goal cards ──
          Column(
            children: WeightGoal.values
                .map(
                  (goal) => _GoalCard(
                    goal: goal,
                    isSelected: _selected == goal,
                    controller: _controllerFor(goal),
                    onTap: () => _select(goal),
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
// GOAL CARD
// ─────────────────────────────────────────────────────────────
class _GoalCard extends StatelessWidget {
  final WeightGoal goal;
  final bool isSelected;
  final AnimationController controller;
  final VoidCallback onTap;

  const _GoalCard({
    super.key,
    required this.goal,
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
          height: 80,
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
              // ── lottie animation (compact square) ──
              const SizedBox(width: 16),
              SizedBox(
                width: 52,
                height: 52,
                child: Lottie.asset(
                  goal.lottiePath,
                  controller: controller,
                  fit: BoxFit.contain,
                  repeat: false,
                ),
              ),

              // ── title + subtitle ──
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      goal.title,
                      style: HealthTextStyles.bodyText.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? HealthColors.primaryRed
                            : HealthColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      goal.subtitle,
                      style: HealthTextStyles.bodyTextSecondary.copyWith(
                        fontSize: 12,
                        color: HealthColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // ── selection indicator (circle / check) ──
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
