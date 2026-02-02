import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:anyfeast/core/theme/app_colors.dart';
import 'package:anyfeast/core/theme/app_text_styles.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';
import 'package:ionicons/ionicons.dart';

class DateInputField extends StatefulWidget {
  final Function(DateTime?) onDateChanged;
  final DateTime? initialDate;

  const DateInputField({
    super.key,
    required this.onDateChanged,
    this.initialDate,
  });

  @override
  State<DateInputField> createState() => _DateInputFieldState();
}

class _DateInputFieldState extends State<DateInputField> {
  late TextEditingController dayController;
  late TextEditingController monthController;
  late TextEditingController yearController;

  late FocusNode dayFocus;
  late FocusNode monthFocus;
  late FocusNode yearFocus;

  @override
  void initState() {
    super.initState();

    dayController = TextEditingController();
    monthController = TextEditingController();
    yearController = TextEditingController();

    dayFocus = FocusNode();
    monthFocus = FocusNode();
    yearFocus = FocusNode();

    if (widget.initialDate != null) {
      dayController.text =
          widget.initialDate!.day.toString().padLeft(2, '0');
      monthController.text =
          widget.initialDate!.month.toString().padLeft(2, '0');
      yearController.text = widget.initialDate!.year.toString();
    }

    dayController.addListener(_onDayChanged);
    monthController.addListener(_onMonthChanged);
    yearController.addListener(_onYearChanged);
  }

  @override
  void dispose() {
    dayController.dispose();
    monthController.dispose();
    yearController.dispose();
    dayFocus.dispose();
    monthFocus.dispose();
    yearFocus.dispose();
    super.dispose();
  }

  void _onDayChanged() {
    if (dayController.text.length == 2) monthFocus.requestFocus();
    _notifyDateChange();
  }

  void _onMonthChanged() {
    if (monthController.text.length == 2) yearFocus.requestFocus();
    _notifyDateChange();
  }

  void _onYearChanged() {
    if (yearController.text.length == 4) yearFocus.unfocus();
    _notifyDateChange();
  }

  void _notifyDateChange() {
    final day = int.tryParse(dayController.text);
    final month = int.tryParse(monthController.text);
    final year = int.tryParse(yearController.text);

    if (day != null &&
        month != null &&
        year != null &&
        day >= 1 &&
        day <= 31 &&
        month >= 1 &&
        month <= 12 &&
        year >= 1900 &&
        year <= DateTime.now().year) {
      try {
        widget.onDateChanged(DateTime(year, month, day));
      } catch (e) {
        widget.onDateChanged(null);
      }
    } else {
      widget.onDateChanged(null);
    }
  }

  Future<void> _showCalendarPicker() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: widget.initialDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: HealthColors.primaryRed,
              onPrimary: Colors.white,
              surface: HealthColors.cardBackground,
              onSurface: HealthColors.textPrimary,
            ),
            dialogBackgroundColor: HealthColors.cardBackground,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        dayController.text = pickedDate.day.toString().padLeft(2, '0');
        monthController.text =
            pickedDate.month.toString().padLeft(2, '0');
        yearController.text = pickedDate.year.toString();
      });
      widget.onDateChanged(pickedDate);
    }
  }

  Widget _buildDateSegment({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    required int maxLength,
  }) {
    return SizedBox(
      width: maxLength == 4 ? 64 : 40,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        cursorColor: HealthColors.primaryRed,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: maxLength,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: HealthTextStyles.bodyText.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
          HealthTextStyles.bodyTextSecondary.copyWith(fontSize: 18),
          counterText: '',
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        Container(
          height: 48,
          decoration: BoxDecoration(
            color: HealthColors.cardBackground,
            borderRadius:
            BorderRadius.circular(HealthSpacing.radiusMedium),
            border:
            Border.all(color: HealthColors.primaryRed, width: 2),
            boxShadow: [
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
               SizedBox(width: HealthSpacing.paddingMedium,),
              // DD
              _buildDateSegment(
                controller: dayController,
                focusNode: dayFocus,
                hint: 'DD',
                maxLength: 2,
              ),

              _separator(),

              // MM
              _buildDateSegment(
                controller: monthController,
                focusNode: monthFocus,
                hint: 'MM',
                maxLength: 2,
              ),

              _separator(),

              // YYYY
              _buildDateSegment(
                controller: yearController,
                focusNode: yearFocus,
                hint: 'YYYY',
                maxLength: 4,
              ),

              const SizedBox(width: HealthSpacing.paddingMedium),
            ],
          ),
        ),

        const SizedBox(width: HealthSpacing.gapSmall),

        // ── calendar picker icon (outside the box) ──
        GestureDetector(
          onTap: _showCalendarPicker,
          child: Icon(
            Ionicons.today_outline,
            color: HealthColors.primaryRed,
            size: 24,
          ),
        ),
      ],
    );
  }

  static Widget _separator() {
    return Text(
      '/',
      style: HealthTextStyles.bodyText.copyWith(
        fontSize: 18,
        color: HealthColors.textSecondary,
      ),
    );
  }
}