import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/label_helpers.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_select_field.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_text_field.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:pak_geodata/pak_geodata.dart';

class ProfileLocationSection extends StatelessWidget {
  const ProfileLocationSection({
    super.key,
    required this.provinces,
    required this.cities,
    required this.provinceId,
    required this.cityId,
    required this.addressController,
    required this.onProvinceChanged,
    required this.onCityChanged,
    required this.provinceError,
    required this.cityError,
    required this.serverFieldErrors,
    required this.enabled,
  });

  final List<PakistanProvince> provinces;
  final List<PakistanCity> cities;
  final String? provinceId;
  final String? cityId;
  final TextEditingController addressController;
  final ValueChanged<String?> onProvinceChanged;
  final ValueChanged<String?> onCityChanged;
  final String? provinceError;
  final String? cityError;
  final Map<String, String> serverFieldErrors;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provinceOptions = [
      for (final province in provinces)
        AppSelectOption(
          value: province.id,
          label: provinceDisplayName(context, province),
        ),
    ];
    final cityOptions = [
      for (final city in cities)
        AppSelectOption(value: city.id, label: cityDisplayName(context, city)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSelectField<String>(
          label: l10n.provinceLabel,
          hint: l10n.provinceHint,
          value: provinceId,
          options: provinceOptions,
          prefixIcon: Symbols.map,
          enabled: enabled,
          errorText: provinceError ?? serverFieldErrors['province_id'],
          onChanged: onProvinceChanged,
        ),
        const SizedBox(height: AppSpacing.lg),
        AppSelectField<String>(
          label: l10n.cityLabel,
          hint: l10n.cityHint,
          value: cityId,
          options: cityOptions,
          prefixIcon: Symbols.location_city,
          enabled: enabled && provinceId != null,
          errorText: cityError ?? serverFieldErrors['city_id'],
          onChanged: onCityChanged,
        ),
        const SizedBox(height: AppSpacing.lg),
        AppTextField(
          label: l10n.addressLabel,
          hint: l10n.addressHint,
          controller: addressController,
          prefixIcon: Symbols.home_work,
          keyboardType: TextInputType.streetAddress,
          textInputAction: TextInputAction.newline,
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.streetAddressLine1],
          maxLines: 2,
          enabled: enabled,
          errorText: serverFieldErrors['address'],
          validator: (value) => Validators.address(value, l10n),
        ),
      ],
    );
  }
}
