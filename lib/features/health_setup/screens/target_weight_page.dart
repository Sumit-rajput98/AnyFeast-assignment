import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ionicons/ionicons.dart';
import 'package:anyfeast/core/theme/app_colors.dart';
import 'package:anyfeast/core/theme/app_text_styles.dart';
import 'package:anyfeast/core/theme/app_spacing.dart';
import 'package:anyfeast/features/health_setup/widgets/health_setup_wrapper.dart';
import 'package:anyfeast/features/health_setup/widgets/health_continue_button.dart';
import 'package:anyfeast/core/utils/page_transitions.dart';

import 'lose_pace_page.dart';

enum _Unit {
  kg('kg', 10, 300),
  lbs('lbs', 22, 660);

  final String label;
  final double min;
  final double max;

  const _Unit(this.label, this.min, this.max);
}

class TargetWeightPage extends StatefulWidget {
  const TargetWeightPage({super.key});

  @override
  State<TargetWeightPage> createState() => _TargetWeightPageState();
}

class _TargetWeightPageState extends State<TargetWeightPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focus = FocusNode();
  _Unit _unit = _Unit.kg;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  double? get _value => double.tryParse(_controller.text);

  bool get _isValid {
    final v = _value;
    return v != null && v >= _unit.min && v <= _unit.max;
  }

  void _nudge(int delta) {
    final current = _value ?? (_unit == _Unit.kg ? 70.0 : 154.0);
    final next = (current + delta).clamp(_unit.min, _unit.max);
    setState(() {
      _controller.text = _formatNum(next);
    });
  }

  void _switchUnit(_Unit newUnit) {
    if (newUnit == _unit) return;
    final v = _value;
    setState(() {
      _unit = newUnit;
      if (v != null) {
        final converted = newUnit == _Unit.lbs ? v * 2.20462 : v / 2.20462;
        _controller.text = _formatNum(
          converted.clamp(newUnit.min, newUnit.max),
        );
      }
    });
  }

  void _handleContinue() {
    if (_isValid) {
      print('Target weight: ${_controller.text} ${_unit.label}');
      navigateWithSlide(context, const LosePacePage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return HealthSetupWrapper(
      currentStep: 4,
      title: 'What is your target weight?',
      subtitle: 'Set a realistic goal based on\nyour current health status.',
      child: Column(
        children: [
          const Spacer(),

          // ── unit toggle ──
          _UnitToggle(current: _unit, onSelect: _switchUnit),

          const SizedBox(height: 32),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // minus button
              _NudgeButton(icon: Ionicons.remove, onTap: () => _nudge(-1)),

              const SizedBox(width: 20),

              // input + unit label
              _WeightInput(
                controller: _controller,
                focusNode: _focus,
                unit: _unit,
                isValid: _isValid,
                hasValue: _value != null,
              ),

              const SizedBox(width: 20),

              // plus button
              _NudgeButton(icon: Ionicons.add, onTap: () => _nudge(1)),
            ],
          ),

          const SizedBox(height: 12),

          AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: (_value != null && !_isValid) ? 1.0 : 0.0,
            child: Text(
              'Please enter a value between ${_unit.min.toInt()} – ${_unit.max.toInt()} ${_unit.label}',
              style: HealthTextStyles.bodyTextSecondary.copyWith(
                fontSize: 13,
                color: HealthColors.primaryRed.withOpacity(0.7),
              ),
            ),
          ),

          const Spacer(),

          HealthContinueButton(isEnabled: _isValid, onPressed: _handleContinue),
        ],
      ),
    );
  }
}

class _UnitToggle extends StatelessWidget {
  final _Unit current;
  final ValueChanged<_Unit> onSelect;

  const _UnitToggle({super.key, required this.current, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: HealthColors.textSecondary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: _Unit.values.map((u) => _pill(u, u == current)).toList(),
      ),
    );
  }

  Widget _pill(_Unit unit, bool active) {
    return GestureDetector(
      onTap: () => onSelect(unit),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 56,
        decoration: BoxDecoration(
          color: active ? HealthColors.primaryRed : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            unit.label,
            style: HealthTextStyles.bodyText.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: active ? Colors.white : HealthColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _NudgeButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _NudgeButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: HealthColors.cardBackground,
          border: Border.all(
            color: HealthColors.textSecondary.withOpacity(0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: HealthColors.shadowLight,
              blurRadius: HealthSpacing.blurLight,
              offset: const Offset(0, HealthSpacing.shadowOffsetY),
            ),
          ],
        ),
        child: Center(
          child: Icon(icon, size: 20, color: HealthColors.primaryRed),
        ),
      ),
    );
  }
}

class _WeightInput extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final _Unit unit;
  final bool isValid;
  final bool hasValue;

  const _WeightInput({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.unit,
    required this.isValid,
    required this.hasValue,
  });

  @override
  Widget build(BuildContext context) {
    final focused = focusNode.hasFocus;

    final Color borderColor = (hasValue && isValid)
        ? HealthColors.primaryRed
        : focused
        ? HealthColors.primaryRed.withOpacity(0.4)
        : HealthColors.textSecondary.withOpacity(0.2);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: 150,
      height: 72,
      decoration: BoxDecoration(
        color: HealthColors.cardBackground,
        borderRadius: BorderRadius.circular(HealthSpacing.radiusMedium),
        border: Border.all(color: borderColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: HealthColors.shadowLight,
            blurRadius: HealthSpacing.blurLight,
            offset: const Offset(0, HealthSpacing.shadowOffsetY),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // numeric TextField – no visible border/decoration
          SizedBox(
            width: 80,
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textAlign: TextAlign.center,
              style: HealthTextStyles.bodyText.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: HealthColors.textPrimary,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: unit == _Unit.kg ? '70' : '154',
                hintStyle: HealthTextStyles.bodyText.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: HealthColors.textSecondary.withOpacity(0.35),
                ),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d{0,3}(\.\d{0,1})?$'),
                ),
              ],
            ),
          ),

          // unit label
          Text(
            unit.label,
            style: HealthTextStyles.bodyText.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: HealthColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ── utility ──
String _formatNum(double v) {
  return v == v.toInt().toDouble()
      ? v.toInt().toString()
      : v.toStringAsFixed(1);
}
