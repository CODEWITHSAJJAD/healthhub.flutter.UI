import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_button.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_error_banner.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_password_field.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/forgot_password_viewmodel.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class ForgotResetStep extends StatefulWidget {
  const ForgotResetStep({super.key});

  @override
  State<ForgotResetStep> createState() => _ForgotResetStepState();
}

class _ForgotResetStepState extends State<ForgotResetStep> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    await context.read<ForgotPasswordViewModel>().resetPassword(
      _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<ForgotPasswordViewModel>();
    final passwordError =
        viewModel.fieldErrors['password'] ??
        viewModel.fieldErrors['new_password'];
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (viewModel.error != null && passwordError == null) ...[
            AppErrorBanner(message: viewModel.error!),
            const SizedBox(height: AppSpacing.lg),
          ],
          AppPasswordField(
            label: l10n.newPasswordLabel,
            hint: l10n.passwordRuleHint,
            controller: _passwordController,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
            enabled: !viewModel.loading,
            errorText: passwordError,
            validator: (value) => Validators.password(value, l10n),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.passwordRuleHint,
            style: context.appText.bodySmall.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppPasswordField(
            label: l10n.confirmPasswordLabel,
            hint: l10n.confirmPasswordLabel,
            controller: _confirmController,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
            enabled: !viewModel.loading,
            onFieldSubmitted: (_) => _submit(),
            validator: (value) => Validators.confirmPassword(
              value,
              _passwordController.text,
              l10n,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: l10n.resetPasswordButton,
            loading: viewModel.loading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
