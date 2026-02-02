import 'package:flutter/material.dart';
import 'package:anyfeast/core/theme/app_colors.dart';
import 'package:anyfeast/core/theme/app_text_styles.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';
import 'package:anyfeast/features/health_setup/widgets/health_setup_wrapper.dart';
import 'package:anyfeast/features/health_setup/widgets/health_continue_button.dart';


enum DietPlan {
  vegetarian(
    'Vegetarian',
    'Plant-based with dairy',
    'assets/diet/vegetarian.png',
  ),
  nonVegetarian(
    'Non-Vegetarian',
    'Includes all meat & poultry',
    'assets/diet/non_vegetarian.png',
  ),
  vegan(
    'Vegan',
    'Purely plant-based',
    'assets/diet/vegan.png',
  ),
  pescatarian(
    'Pescatarian',
    'Fish & seafood only',
    'assets/diet/pescatarian.png',
  ),
  eggetarian(
    'Eggetarian',
    'Vegetarian plus eggs',
    'assets/diet/eggetarian.png',
  ),
  jain(
    'Jain',
    'No root vegetables',
    'assets/diet/jain.png',
  ),
  highProtein(
    'High Protein',
    'Focused on muscle building',
    'assets/diet/high_protein.png',
  ),
  diabeticFriendly(
    'Diabetic Friendly',
    'Low glycemic index',
    'assets/diet/diabetic_friendly.png',
  );

  final String title;
  final String description;
  final String assetPath;

  const DietPlan(this.title, this.description, this.assetPath);
}

// ─────────────────────────────────────────────────────────────
// PAGE
// ─────────────────────────────────────────────────────────────
/// Diet Plan Selection Page – Step 6 of 12
class DietPlanPage extends StatefulWidget {
  const DietPlanPage({super.key});

  @override
  State<DietPlanPage> createState() => _DietPlanPageState();
}

class _DietPlanPageState extends State<DietPlanPage> {
  final Set<DietPlan> _selected = {};

  void _toggle(DietPlan plan) {
    setState(() {
      if (_selected.contains(plan)) {
        _selected.remove(plan);
      } else {
        _selected.add(plan);
      }
    });
  }

  void _handleContinue() {
    if (_selected.isNotEmpty) {
      print('Selected diets: ${_selected.map((d) => d.name).join(', ')}');
      // Navigator.push(context, ...);
    }
  }

  @override
  Widget build(BuildContext context) {
    return HealthSetupWrapper(
      currentStep: 6,
      title: 'What is your diet plan?',
      subtitle: 'Select all the dietary preferences\nthat apply to you.',
      child: Column(
        children: [
          const SizedBox(height: 8),

          // ── 2-column grid of diet cards ──
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.zero,
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.88, // slightly taller than wide
              ),
              itemCount: DietPlan.values.length,
              itemBuilder: (context, i) {
                final plan = DietPlan.values[i];
                return _DietCard(
                  plan: plan,
                  isSelected: _selected.contains(plan),
                  onTap: () => _toggle(plan),
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          HealthContinueButton(
            isEnabled: _selected.isNotEmpty,
            onPressed: _handleContinue,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// DIET CARD
// Compact vertical card: icon at top, title + description below,
// checkbox indicator bottom-right corner.
// ─────────────────────────────────────────────────────────────
class _DietCard extends StatelessWidget {
  final DietPlan plan;
  final bool isSelected;
  final VoidCallback onTap;

  const _DietCard({
    super.key,
    required this.plan,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(14),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── icon ──
            Center(
              child: Image.asset(
                plan.assetPath,
                width: 56,
                height: 56,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 10),

            // ── title ──
            Text(
              plan.title,
              style: HealthTextStyles.bodyText.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? HealthColors.primaryRed
                    : HealthColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 3),

            // ── description ──
            Expanded(
              child: Text(
                plan.description,
                style: HealthTextStyles.bodyTextSecondary.copyWith(
                  fontSize: 11,
                  color: HealthColors.textSecondary,
                  height: 1.35,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // ── checkbox indicator ──
            Align(
              alignment: Alignment.bottomRight,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: isSelected
                      ? HealthColors.primaryRed
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(4),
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
                  size: 13,
                  color: Colors.white,
                )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}