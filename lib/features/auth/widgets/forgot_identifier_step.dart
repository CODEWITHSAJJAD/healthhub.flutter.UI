import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_button.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_error_banner.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_text_field.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/forgot_password_viewmodel.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class ForgotIdentifierStep extends StatefulWidget {
  const ForgotIdentifierStep({super.key});

  @override
  State<ForgotIdentifierStep> createState() => _ForgotIdentifierStepState();
}

class _ForgotIdentifierStepState extends State<ForgotIdentifierStep> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    await context.read<ForgotPasswordViewModel>().requestCode(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<ForgotPasswordViewModel>();
    final fieldError = viewModel.fieldErrors['identifier'];
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (viewModel.error != null && fieldError == null) ...[
            AppErrorBanner(message: viewModel.error!),
            const SizedBox(height: AppSpacing.lg),
          ],
          AppTextField(
            label: l10n.emailOrPhoneLabel,
            hint: l10n.emailOrPhoneHint,
            controller: _controller,
            prefixIcon: Symbols.alternate_email,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            textDirection: TextDirection.ltr,
            enabled: !viewModel.loading,
            errorText: fieldError,
            validator: (value) => Validators.emailOrPhone(value, l10n),
            onFieldSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: l10n.sendCodeButton,
            loading: viewModel.loading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
