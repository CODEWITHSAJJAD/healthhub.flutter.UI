import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/input_formatters.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_date_field.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_select_field.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_text_field.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';

class ProfilePersonalSection extends StatelessWidget {
  const ProfilePersonalSection({
    super.key,
    required this.nameController,
    required this.cnicController,
    required this.gender,
    required this.dateOfBirth,
    required this.onGenderChanged,
    required this.onDateOfBirthChanged,
    required this.genderError,
    required this.dateOfBirthError,
    required this.serverFieldErrors,
    required this.enabled,
  });

  final TextEditingController nameController;
  final TextEditingController cnicController;
  final Gender? gender;
  final DateTime? dateOfBirth;
  final ValueChanged<Gender?> onGenderChanged;
  final ValueChanged<DateTime> onDateOfBirthChanged;
  final String? genderError;
  final String? dateOfBirthError;
  final Map<String, String> serverFieldErrors;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final genderOptions = [
      AppSelectOption(value: Gender.male, label: l10n.genderMale),
      AppSelectOption(value: Gender.female, label: l10n.genderFemale),
      AppSelectOption(value: Gender.other, label: l10n.genderOther),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: l10n.fullNameLabel,
          hint: l10n.fullNameHint,
          controller: nameController,
          prefixIcon: Symbols.person,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.name],
          enabled: enabled,
          errorText: serverFieldErrors['name'],
          validator: (value) => Validators.fullName(value, l10n),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppTextField(
          label: l10n.cnicLabel,
          hint: l10n.cnicHint,
          controller: cnicController,
          prefixIcon: Symbols.badge,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          textDirection: TextDirection.ltr,
          inputFormatters: const [CnicInputFormatter()],
          enabled: enabled,
          errorText: serverFieldErrors['cnic'],
          validator: (value) => Validators.cnic(value, l10n),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppSelectField<Gender>(
          label: l10n.genderLabel,
          hint: l10n.genderHint,
          value: gender,
          options: genderOptions,
          prefixIcon: Symbols.wc,
          enabled: enabled,
          errorText: genderError ?? serverFieldErrors['gender'],
          onChanged: onGenderChanged,
        ),
        const SizedBox(height: AppSpacing.lg),
        AppDateField(
          label: l10n.dobLabel,
          hint: l10n.dobHint,
          value: dateOfBirth,
          prefixIcon: Symbols.cake,
          enabled: enabled,
          errorText:
              dateOfBirthError ??
              serverFieldErrors['date_of_birth'] ??
              serverFieldErrors['dob'],
          onChanged: onDateOfBirthChanged,
        ),
      ],
    );
  }
}
