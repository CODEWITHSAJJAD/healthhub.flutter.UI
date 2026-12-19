import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class ProfileSetupHeader extends StatelessWidget {
  const ProfileSetupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(Symbols.ecg_heart, color: colors.onPrimary, size: 23),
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
            TextButton.icon(
              onPressed: () => context.read<SessionViewModel>().logout(),
              icon: const Icon(Icons.logout, size: 18),
              label: Text(l10n.logoutButton),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          l10n.profileSetupTitle,
          style: context.appText.headlineLarge.copyWith(
            color: colors.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.profileSetupSubtitle,
          style: context.appText.bodyMedium.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
