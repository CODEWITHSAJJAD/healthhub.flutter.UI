import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_brand_header.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_footer_link.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/signup_form.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';

class SignupBody extends StatelessWidget {
  const SignupBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthBrandHeader(title: l10n.signupTitle, subtitle: l10n.signupSubtitle),
        const SizedBox(height: AppSpacing.xl),
        const SignupForm(),
        const SizedBox(height: AppSpacing.lg),
        AuthFooterLink(
          prompt: l10n.haveAccountPrompt,
          actionLabel: l10n.loginLink,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
