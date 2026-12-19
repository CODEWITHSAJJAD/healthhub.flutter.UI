import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/localization/locale_viewmodel.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class AuthBrandHeader extends StatelessWidget {
  const AuthBrandHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.showBrand = true,
  });

  final String title;
  final String subtitle;
  final bool showBrand;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    final localeViewModel = context.watch<LocaleViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showBrand) ...[
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                ),
                child: Icon(
                  Symbols.ecg_heart,
                  color: colors.onPrimary,
                  size: 26,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  l10n.appName,
                  style: context.appText.headlineSmall.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              Tooltip(
                message: l10n.switchLanguageTooltip,
                child: TextButton(
                  onPressed: localeViewModel.toggleLanguage,
                  child: Text(
                    localeViewModel.isUrdu
                        ? l10n.languageEnglish
                        : l10n.languageUrdu,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
        Text(
          title,
          style: context.appText.headlineLarge.copyWith(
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
