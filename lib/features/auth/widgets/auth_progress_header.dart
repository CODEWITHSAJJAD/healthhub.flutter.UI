import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';

class AuthProgressHeader extends StatelessWidget {
  const AuthProgressHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onBack,
    this.step,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onBack;
  final int? step;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton.filledTonal(
              tooltip: l10n.back,
              onPressed: onBack,
              icon: const Icon(Symbols.arrow_back, size: 20),
              style: IconButton.styleFrom(
                backgroundColor: colors.surfaceContainerLow,
                foregroundColor: colors.onSurface,
              ),
            ),
            const Spacer(),
            if (step != null)
              Text(
                '$step / 3',
                style: context.appText.labelMedium.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colors.secondaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(Symbols.lock_reset, color: colors.primary, size: 22),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                l10n.appName,
                style: context.appText.titleLarge.copyWith(
                  color: colors.onSurface,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          title,
          style: context.appText.headlineMobile.copyWith(
            color: colors.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          subtitle,
          style: context.appText.bodyMedium.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
