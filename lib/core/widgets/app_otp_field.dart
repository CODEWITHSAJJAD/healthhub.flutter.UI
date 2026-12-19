import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:pinput/pinput.dart';

class AppOtpField extends StatelessWidget {
  const AppOtpField({
    super.key,
    required this.label,
    required this.controller,
    this.onChanged,
    this.onCompleted,
    this.errorText,
    this.enabled = true,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final String? errorText;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    PinTheme theme({required Color borderColor, Color? fillColor}) {
      return PinTheme(
        width: 44,
        height: 54,
        margin: const EdgeInsets.symmetric(horizontal: 3),
        textStyle: context.appText.titleLarge.copyWith(
          color: colors.onSurface,
          fontFamily: 'SpaceMono',
        ),
        decoration: BoxDecoration(
          color: fillColor ?? colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: borderColor),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.appText.labelLarge.copyWith(color: colors.onSurface),
        ),
        const SizedBox(height: AppSpacing.sm),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Pinput(
            length: 6,
            controller: controller,
            enabled: enabled,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: onChanged,
            onCompleted: onCompleted,
            defaultPinTheme: theme(borderColor: colors.outlineVariant),
            focusedPinTheme: theme(
              borderColor: colors.primary,
              fillColor: colors.surfaceContainerLowest,
            ),
            submittedPinTheme: theme(
              borderColor: colors.primary,
              fillColor: colors.secondaryContainer.withValues(alpha: 0.35),
            ),
            errorPinTheme: theme(borderColor: colors.error),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            errorText!,
            style: context.appText.bodySmall.copyWith(color: colors.error),
          ),
        ],
      ],
    );
  }
}
