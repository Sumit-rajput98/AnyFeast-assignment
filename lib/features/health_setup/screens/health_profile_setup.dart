import 'package:flutter/material.dart';
import 'package:anyfeast/features/health_setup/widgets/health_setup_wrapper.dart';
import 'package:anyfeast/features/health_setup/widgets/health_continue_button.dart';
import 'package:anyfeast/features/health_setup/widgets/gender_card.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';
import 'package:anyfeast/core/utils/page_transitions.dart';

import 'date_of_birth_page.dart';

class GenderSelectorPage extends StatefulWidget {
  const GenderSelectorPage({super.key});

  @override
  State<GenderSelectorPage> createState() => _GenderSelectorPageState();
}

class _GenderSelectorPageState extends State<GenderSelectorPage>
    with TickerProviderStateMixin {
  String? selectedGender;
  late AnimationController maleController;
  late AnimationController femaleController;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers for both Lottie animations
    maleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    femaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // Keep animations at first frame (static)
    maleController.value = 0;
    femaleController.value = 0;
  }

  @override
  void dispose() {
    maleController.dispose();
    femaleController.dispose();
    super.dispose();
  }

  void selectGender(String gender) {
    setState(() {
      selectedGender = gender;
    });

    if (gender == 'male') {
      femaleController.reset();
      maleController.forward(from: 0);
    } else {
      maleController.reset();
      femaleController.forward(from: 0);
    }
  }

  void handleContinue() {
    if (selectedGender != null) {
      // TODO: Navigate to next page (Date of Birth)
      print('Selected gender: $selectedGender');
      navigateWithSlide(context, const DateOfBirthPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return HealthSetupWrapper(
      currentStep: 1,
      title: 'What is your gender?',
      subtitle: 'This helps us calculate your nutritional\nneeds accurately.',
      child: Column(
        children: [
          const SizedBox(height: HealthSpacing.paddingXXLarge),

          // Gender selection cards
          Row(
            children: [
              // Male card
              Expanded(
                child: GenderCard(
                  gender: 'male',
                  label: 'Male',
                  isSelected: selectedGender == 'male',
                  onTap: () => selectGender('male'),
                  lottieController: maleController,
                  lottiePath: 'assets/male.json',
                ),
              ),

              const SizedBox(width: HealthSpacing.gapLarge),

              // Female card
              Expanded(
                child: GenderCard(
                  gender: 'female',
                  label: 'Female',
                  isSelected: selectedGender == 'female',
                  onTap: () => selectGender('female'),
                  lottieController: femaleController,
                  lottiePath: 'assets/female.json',
                ),
              ),
            ],
          ),

          const Spacer(),

          // Continue button
          HealthContinueButton(
            isEnabled: selectedGender != null,
            onPressed: handleContinue,
          ),
        ],
      ),
    );
  }
}
