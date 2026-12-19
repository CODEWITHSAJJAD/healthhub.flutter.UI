import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/forgot_password_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_progress_header.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/forgot_identifier_step.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/forgot_otp_step.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/forgot_reset_step.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/forgot_success_view.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class ForgotPasswordBody extends StatelessWidget {
  const ForgotPasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<ForgotPasswordViewModel>();
    final step = viewModel.step;

    if (step == ForgotPasswordStep.success) {
      return const ForgotSuccessView();
    }

    late final String title;
    late final String subtitle;
    late final int stepNumber;
    late final VoidCallback onBack;

    switch (step) {
      case ForgotPasswordStep.identifier:
        title = l10n.forgotTitle;
        subtitle = l10n.forgotSubtitle;
        stepNumber = 1;
        onBack = () => Navigator.of(context).pop();
        break;
      case ForgotPasswordStep.otp:
        title = l10n.otpTitle;
        subtitle = l10n.otpSubtitle(
          viewModel.challenge?.destination ?? viewModel.identifier,
        );
        stepNumber = 2;
        onBack = viewModel.backToIdentifier;
        break;
      case ForgotPasswordStep.reset:
        title = l10n.resetTitle;
        subtitle = l10n.resetSubtitle;
        stepNumber = 3;
        onBack = viewModel.backToIdentifier;
        break;
      case ForgotPasswordStep.success:
        return const ForgotSuccessView();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthProgressHeader(
          title: title,
          subtitle: subtitle,
          step: stepNumber,
          onBack: onBack,
        ),
        const SizedBox(height: AppSpacing.xl),
        switch (step) {
          ForgotPasswordStep.identifier => const ForgotIdentifierStep(),
          ForgotPasswordStep.otp => const ForgotOtpStep(),
          ForgotPasswordStep.reset => const ForgotResetStep(),
          ForgotPasswordStep.success => const SizedBox.shrink(),
        },
      ],
    );
  }
}
