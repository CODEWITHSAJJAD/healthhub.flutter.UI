import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:material_symbols_icons/symbols.dart';

class AppDateField extends StatelessWidget {
  const AppDateField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.onChanged,
    this.errorText,
    this.enabled = true,
    this.firstDate,
    this.lastDate,
    this.prefixIcon = Symbols.calendar_today,
  });

  final String label;
  final String hint;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final String? errorText;
  final bool enabled;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final IconData? prefixIcon;

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = value ?? DateTime(today.year - 25, today.month, today.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isAfter(today) ? today : initial,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? today,
      helpText: label,
      cancelText: MaterialLocalizations.of(context).cancelButtonLabel,
      confirmText: MaterialLocalizations.of(context).okButtonLabel,
    );
    if (picked != null) {
      onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final formatted = value == null
        ? null
        : MaterialLocalizations.of(context).formatMediumDate(value!);
    return Semantics(
      button: true,
      enabled: enabled,
      label: formatted == null ? '$label, $hint' : '$label, $formatted',
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: enabled ? () => _pick(context) : null,
        child: InputDecorator(
          isEmpty: formatted == null,
          decoration: InputDecoration(
            labelText: label,
            errorText: errorText,
            enabled: enabled,
            prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 20),
            suffixIcon: Icon(
              Symbols.calendar_month,
              size: 20,
              color: colors.onSurfaceVariant,
            ),
          ),
          child: Text(
            formatted ?? hint,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.appText.bodyLarge.copyWith(
              color: formatted == null
                  ? colors.onSurfaceVariant.withValues(alpha: 0.75)
                  : colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
