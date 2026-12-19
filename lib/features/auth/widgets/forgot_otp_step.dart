import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_button.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_error_banner.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_otp_field.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/forgot_password_viewmodel.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class ForgotOtpStep extends StatefulWidget {
  const ForgotOtpStep({super.key});

  @override
  State<ForgotOtpStep> createState() => _ForgotOtpStepState();
}

class _ForgotOtpStepState extends State<ForgotOtpStep> {
  final _controller = TextEditingController();
  String? _validationError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final l10n = AppLocalizations.of(context);
    final validation = Validators.otp(_controller.text, l10n);
    setState(() => _validationError = validation);
    if (validation != null) {
      return;
    }
    await context.read<ForgotPasswordViewModel>().verifyOtp(
      _controller.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<ForgotPasswordViewModel>();
    final fieldError = viewModel.fieldErrors['otp'] ?? _validationError;
    final debugOtp = viewModel.challenge?.debugOtp;
    final resendLabel = viewModel.secondsRemaining > 0
        ? l10n.resendInSeconds(viewModel.secondsRemaining)
        : l10n.resendCode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (viewModel.error != null && fieldError == null) ...[
          AppErrorBanner(message: viewModel.error!),
          const SizedBox(height: AppSpacing.lg),
        ],
        if (debugOtp != null) ...[
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.colors.secondaryContainer.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.science_outlined,
                  size: 18,
                  color: context.colors.primary,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.mockOtpCode(debugOtp),
                    style: context.appText.monoSmall.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        AppOtpField(
          label: l10n.otpLabel,
          controller: _controller,
          enabled: !viewModel.loading,
          errorText: fieldError,
          onChanged: (_) {
            if (_validationError != null) {
              setState(() => _validationError = null);
            }
          },
          onCompleted: (_) => _verify(),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: l10n.verifyCodeButton,
          loading: viewModel.loading,
          onPressed: _verify,
        ),
        const SizedBox(height: AppSpacing.sm),
        Center(
          child: TextButton(
            onPressed: viewModel.secondsRemaining > 0 || viewModel.loading
                ? null
                : () => context.read<ForgotPasswordViewModel>().resendCode(),
            child: Text(resendLabel),
          ),
        ),
      ],
    );
  }
}
