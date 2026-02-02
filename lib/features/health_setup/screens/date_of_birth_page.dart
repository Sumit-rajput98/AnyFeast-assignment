import 'package:anyfeast/features/health_setup/screens/primary_goal_page.dart';
import 'package:flutter/material.dart';
import 'package:anyfeast/features/health_setup/widgets/health_setup_wrapper.dart';
import 'package:anyfeast/features/health_setup/widgets/health_continue_button.dart';
import 'package:anyfeast/features/health_setup/widgets/date_input_field.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';
import 'package:anyfeast/core/utils/page_transitions.dart';

/// Date of Birth Selection Page - Step 2 of 12
class DateOfBirthPage extends StatefulWidget {
  const DateOfBirthPage({super.key});

  @override
  State<DateOfBirthPage> createState() => _DateOfBirthPageState();
}

class _DateOfBirthPageState extends State<DateOfBirthPage> {
  DateTime? selectedDate;

  void handleDateChanged(DateTime? date) {
    setState(() {
      selectedDate = date;
    });
  }

  void handleContinue() {
    if (selectedDate != null) {
      // TODO: Navigate to next page (Step 3)
      print('Selected date: $selectedDate');
      navigateWithSlide(context, PrimaryGoalPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return HealthSetupWrapper(
      currentStep: 2,
      title: 'When were you born?',
      subtitle: 'This helps us personalize your health\nrecommendations.',
      child: Column(
        children: [
          const SizedBox(height: HealthSpacing.paddingXXLarge),

          // Date input field
          DateInputField(
            onDateChanged: handleDateChanged,
            initialDate: selectedDate,
          ),

          const Spacer(),

          // Continue button
          HealthContinueButton(
            isEnabled: selectedDate != null,
            onPressed: handleContinue,
          ),
        ],
      ),
    );
  }
}
