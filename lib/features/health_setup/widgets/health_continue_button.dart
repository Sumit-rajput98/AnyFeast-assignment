import 'package:flutter/material.dart';
import 'package:anyfeast/core/theme/app_colors.dart';
import 'package:anyfeast/core/theme/app_text_styles.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';

/// Reusable Continue Button for Health Setup flow
class HealthContinueButton extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback onPressed;
  final String text;
  final bool isLoading;

  const HealthContinueButton({
    Key? key,
    required this.isEnabled,
    required this.onPressed,
    this.text = 'Continue',
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: HealthSpacing.buttonHeight,
      margin: const EdgeInsets.only(bottom: HealthSpacing.paddingXXLarge),
      child: ElevatedButton(
        onPressed: isEnabled && !isLoading ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: HealthColors.primaryRed,
          disabledBackgroundColor: HealthColors.disabledButton,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HealthSpacing.radiusMedium),
          ),
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                text,
                style: isEnabled
                    ? HealthTextStyles.buttonText
                    : HealthTextStyles.buttonTextDisabled,
              ),
      ),
    );
  }
}
