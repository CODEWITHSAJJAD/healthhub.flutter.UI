import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_button.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_error_banner.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_password_field.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_text_field.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/signup_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/role_selector.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  UserRole? _selectedRole;
  String? _roleError;

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final role = _selectedRole;
    setState(() {
      _roleError = role == null ? l10n.validationRole : null;
    });
    final formValid = _formKey.currentState?.validate() ?? false;
    if (role == null || !formValid) {
      return;
    }

    final success = await context.read<SignupViewModel>().signup(
      role: role,
      email: _emailController.text,
      phone: _phoneController.text,
      password: _passwordController.text,
    );
    if (success && mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<SignupViewModel>();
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
            RoleSelector(
              selectedRole: _selectedRole,
              errorText: _roleError,
              enabled: !viewModel.loading,
              onSelected: (role) {
                setState(() {
                  _selectedRole = role;
                  _roleError = null;
                });
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              label: l10n.emailLabel,
              hint: l10n.emailHint,
              controller: _emailController,
              prefixIcon: Symbols.mail,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              textDirection: TextDirection.ltr,
              enabled: !viewModel.loading,
              errorText: viewModel.fieldErrors['email'],
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.validationRequired;
                }
                if (!Validators.isEmail(value)) {
                  return l10n.validationEmailOrPhone;
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              label: l10n.phoneLabel,
              hint: l10n.phoneHint,
              controller: _phoneController,
              prefixIcon: Symbols.smartphone,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumber],
              textDirection: TextDirection.ltr,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-\s]')),
                LengthLimitingTextInputFormatter(16),
              ],
              enabled: !viewModel.loading,
              errorText: viewModel.fieldErrors['phone'],
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.validationRequired;
                }
                return Validators.isPakPhone(value)
                    ? null
                    : l10n.validationPhone;
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            AppPasswordField(
              label: l10n.passwordLabel,
              hint: l10n.passwordRuleHint,
              controller: _passwordController,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.newPassword],
              enabled: !viewModel.loading,
              errorText: viewModel.fieldErrors['password'],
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
              label: l10n.signupButton,
              loading: viewModel.loading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
