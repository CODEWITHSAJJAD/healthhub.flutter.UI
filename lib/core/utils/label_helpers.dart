import 'package:flutter/widgets.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:pak_geodata/pak_geodata.dart';

String roleLabel(AppLocalizations l10n, UserRole role) {
  switch (role) {
    case UserRole.admin:
      return l10n.roleAdmin;
    case UserRole.doctor:
      return l10n.roleDoctorSingular;
    case UserRole.patient:
      return l10n.rolePatientSingular;
  }
}

String? genderLabel(AppLocalizations l10n, Gender? gender) {
  switch (gender) {
    case Gender.male:
      return l10n.genderMale;
    case Gender.female:
      return l10n.genderFemale;
    case Gender.other:
      return l10n.genderOther;
    case null:
      return null;
  }
}

String provinceDisplayName(BuildContext context, PakistanProvince province) {
  return Localizations.localeOf(context).languageCode == 'ur'
      ? province.urduName
      : province.name;
}

String cityDisplayName(BuildContext context, PakistanCity city) {
  return Localizations.localeOf(context).languageCode == 'ur'
      ? city.urduName
      : city.name;
}
