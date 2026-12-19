import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_button.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';

class ForgotSuccessView extends StatelessWidget {
  const ForgotSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.xl),
        Center(
          child: Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: colors.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(Symbols.check_circle, size: 44, color: colors.primary),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          l10n.passwordUpdatedTitle,
          textAlign: TextAlign.center,
          style: context.appText.headlineMobile.copyWith(
            color: colors.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.passwordUpdatedSubtitle,
          textAlign: TextAlign.center,
          style: context.appText.bodyMedium.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: l10n.backToLoginButton,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
