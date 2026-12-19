import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_button.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_error_banner.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/profile_setup_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_location_section.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_personal_section.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class ProfileSetupForm extends StatefulWidget {
  const ProfileSetupForm({super.key});

  @override
  State<ProfileSetupForm> createState() => _ProfileSetupFormState();
}

class _ProfileSetupFormState extends State<ProfileSetupForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _cnicController = TextEditingController();
  final _addressController = TextEditingController();

  String? _genderError;
  String? _dobError;
  String? _provinceError;
  String? _cityError;

  @override
  void dispose() {
    _nameController.dispose();
    _cnicController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.read<ProfileSetupViewModel>();
    final formValid = _formKey.currentState?.validate() ?? false;

    final genderError = Validators.gender(viewModel.gender, l10n);
    final dobError = Validators.dob(viewModel.dateOfBirth, l10n);
    final provinceError = Validators.province(viewModel.provinceId, l10n);
    final cityError = Validators.city(viewModel.cityId, l10n);

    setState(() {
      _genderError = genderError;
      _dobError = dobError;
      _provinceError = provinceError;
      _cityError = cityError;
    });

    if (!formValid ||
        genderError != null ||
        dobError != null ||
        provinceError != null ||
        cityError != null) {
      return;
    }

    await viewModel.completeProfile(
      name: _nameController.text,
      cnic: _cnicController.text,
      address: _addressController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<ProfileSetupViewModel>();

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (viewModel.error != null) ...[
            AppErrorBanner(message: viewModel.error!),
            const SizedBox(height: AppSpacing.lg),
          ],
          Text(
            l10n.profilePersonalInfo,
            style: context.appText.titleMedium.copyWith(
              color: context.colors.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ProfilePersonalSection(
            nameController: _nameController,
            cnicController: _cnicController,
            gender: viewModel.gender,
            dateOfBirth: viewModel.dateOfBirth,
            genderError: _genderError,
            dateOfBirthError: _dobError,
            serverFieldErrors: viewModel.fieldErrors,
            enabled: !viewModel.loading,
            onGenderChanged: (value) {
              viewModel.selectGender(value);
              setState(() => _genderError = null);
            },
            onDateOfBirthChanged: (value) {
              viewModel.selectDateOfBirth(value);
              setState(() => _dobError = null);
            },
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            l10n.profileLocation,
            style: context.appText.titleMedium.copyWith(
              color: context.colors.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ProfileLocationSection(
            provinces: viewModel.provinces,
            cities: viewModel.cities,
            provinceId: viewModel.provinceId,
            cityId: viewModel.cityId,
            addressController: _addressController,
            provinceError: _provinceError,
            cityError: _cityError,
            serverFieldErrors: viewModel.fieldErrors,
            enabled: !viewModel.loading,
            onProvinceChanged: (value) {
              viewModel.selectProvince(value);
              setState(() {
                _provinceError = null;
                _cityError = null;
              });
            },
            onCityChanged: (value) {
              viewModel.selectCity(value);
              setState(() => _cityError = null);
            },
          ),
          const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: l10n.saveProfileButton,
            loading: viewModel.loading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
