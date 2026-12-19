import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/auth/screens/signup_screen.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_brand_header.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_footer_link.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/login_form.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.xl),
        AuthBrandHeader(title: l10n.loginTitle, subtitle: l10n.loginSubtitle),
        const SizedBox(height: AppSpacing.xl),
        const LoginForm(),
        const SizedBox(height: AppSpacing.lg),
        AuthFooterLink(
          prompt: l10n.noAccountPrompt,
          actionLabel: l10n.signupLink,
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SignupScreen()),
            );
          },
        ),
      ],
    );
  }
}
