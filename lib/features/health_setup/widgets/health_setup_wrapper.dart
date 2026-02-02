import 'package:flutter/material.dart';
import 'package:anyfeast/core/theme/app_colors.dart';
import 'package:anyfeast/core/theme/app_text_styles.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';
import 'step_indicator.dart';


class HealthSetupWrapper extends StatelessWidget {
  final int currentStep;
  final String title;
  final String subtitle;
  final Widget child;
  final bool showBackButton;
  final VoidCallback? onBack;

  const HealthSetupWrapper({
    super.key,
    required this.currentStep,
    required this.title,
    required this.subtitle,
    required this.child,
    this.showBackButton = true,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: HealthColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HealthSpacing.paddingHorizontal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: HealthSpacing.paddingLarge),

              // Header section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back button
                  if (showBackButton)
                    GestureDetector(
                      onTap: onBack ?? () => Navigator.pop(context),
                      child: Container(
                        width: HealthSpacing.backButtonSize,
                        height: HealthSpacing.backButtonSize,
                        decoration: BoxDecoration(
                          color: HealthColors.cardBackground,
                          borderRadius: BorderRadius.circular(
                            HealthSpacing.radiusSmall,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: HealthColors.shadowLight,
                              blurRadius: HealthSpacing.blurLight,
                              offset: const Offset(
                                0,
                                HealthSpacing.shadowOffsetY,
                              ),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: HealthSpacing.iconMedium,
                          color: HealthColors.textPrimary,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: HealthSpacing.backButtonSize),

                  // Title
                  Expanded(
                    child: Center(
                      child: Text(
                        'Health Profile Setup',
                        style: HealthTextStyles.headerTitle,
                      ),
                    ),
                  ),

                  // Spacer to balance the layout
                  const SizedBox(width: HealthSpacing.backButtonSize),
                ],
              ),

              const SizedBox(height: HealthSpacing.gapLarge),

              // Step indicator
              StepIndicator(currentStep: currentStep),

              const SizedBox(height: HealthSpacing.gapXLarge),

              // Page title
              Text(title, style: HealthTextStyles.pageTitle),

              const SizedBox(height: HealthSpacing.gapSmall),

              // Subtitle
              Text(subtitle, style: HealthTextStyles.pageSubtitle),

              const SizedBox(height: HealthSpacing.paddingLarge),

              // Content
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}
