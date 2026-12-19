import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_button.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_error_banner.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_password_field.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_text_field.dart';
import 'package:healthhub_flutter_ui/features/auth/screens/forgot_password_screen.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/login_viewmodel.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    await context.read<LoginViewModel>().login(
      identifier: _identifierController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<LoginViewModel>();
    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (viewModel.error != null) ...[
              AppErrorBanner(message: viewModel.error!),
              const SizedBox(height: AppSpacing.lg),
            ],
            AppTextField(
              label: l10n.emailOrPhoneLabel,
              hint: l10n.emailOrPhoneHint,
              controller: _identifierController,
              prefixIcon: Symbols.alternate_email,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.username],
              textDirection: TextDirection.ltr,
              enabled: !viewModel.loading,
              errorText:
                  viewModel.fieldErrors['identifier'] ??
                  viewModel.fieldErrors['email'],
              validator: (value) => Validators.emailOrPhone(value, l10n),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppPasswordField(
              label: l10n.passwordLabel,
              hint: l10n.passwordHint,
              controller: _passwordController,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              enabled: !viewModel.loading,
              errorText: viewModel.fieldErrors['password'],
              validator: (value) => Validators.loginPassword(value, l10n),
              onFieldSubmitted: (_) => _submit(),
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: viewModel.loading
                    ? null
                    : () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ForgotPasswordScreen(),
                          ),
                        );
                      },
                child: Text(l10n.forgotPasswordLink),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: l10n.loginButton,
              loading: viewModel.loading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
