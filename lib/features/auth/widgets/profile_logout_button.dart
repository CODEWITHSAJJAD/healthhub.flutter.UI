import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_button.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class ProfileLogoutButton extends StatelessWidget {
  const ProfileLogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppButton(
      label: l10n.logoutButton,
      icon: Icons.logout,
      variant: AppButtonVariant.secondary,
      onPressed: () => context.read<SessionViewModel>().logout(),
    );
  }
}
