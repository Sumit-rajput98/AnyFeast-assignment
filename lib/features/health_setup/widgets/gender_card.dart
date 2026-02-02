import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:anyfeast/core/theme/app_colors.dart';
import 'package:anyfeast/core/theme/app_text_styles.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';

/// Reusable Gender Selection Card with Lottie animation
class GenderCard extends StatelessWidget {
  final String gender;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final AnimationController lottieController;
  final String lottiePath;

  const GenderCard({
    Key? key,
    required this.gender,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.lottieController,
    required this.lottiePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(
          vertical: HealthSpacing.paddingXLarge,
        ),
        decoration: BoxDecoration(
          color: HealthColors.cardBackground,
          borderRadius: BorderRadius.circular(HealthSpacing.radiusLarge),
          border: Border.all(
            color: isSelected
                ? HealthColors.primaryRed
                : HealthColors.borderTransparent,
            width: HealthSpacing.borderWidthMedium,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? HealthColors.shadowRed
                  : HealthColors.shadowLight,
              blurRadius: isSelected
                  ? HealthSpacing.blurMedium
                  : HealthSpacing.blurLight,
              offset: const Offset(0, HealthSpacing.shadowOffsetYLarge),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Lottie animation
            SizedBox(
              height: HealthSpacing.lottieHeight,
              child: Lottie.asset(
                lottiePath,
                controller: lottieController,
                fit: BoxFit.contain,
                repeat: false,
              ),
            ),

            const SizedBox(height: HealthSpacing.gapMedium),

            // Label
            Text(
              label,
              style: isSelected
                  ? HealthTextStyles.cardLabelSelected
                  : HealthTextStyles.cardLabelUnselected,
            ),

            const SizedBox(height: HealthSpacing.gapSmall),

            // Selection indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: HealthSpacing.checkIconSize,
              height: HealthSpacing.checkIconSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? HealthColors.primaryRed
                    : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? HealthColors.primaryRed
                      : HealthColors.borderLight,
                  width: HealthSpacing.borderWidthThin,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: HealthSpacing.iconSmall,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
