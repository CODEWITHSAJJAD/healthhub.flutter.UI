import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/localization/locale_viewmodel.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class ProfileTopBar extends StatelessWidget {
  const ProfileTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeViewModel = context.watch<LocaleViewModel>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          Builder(
            builder: (context) => IconButton(
              tooltip: l10n.drawerOpenTooltip,
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Symbols.menu),
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              l10n.profileTitle,
              style: context.appText.headlineMobile.copyWith(
                color: context.colors.onSurface,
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
    );
  }
}
