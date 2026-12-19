import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/utils/label_helpers.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key, required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    final material = MaterialLocalizations.of(context);
    final dob = user.dateOfBirth == null
        ? l10n.notProvided
        : material.formatMediumDate(user.dateOfBirth!);
    final location = [
      if (user.cityName.trim().isNotEmpty) user.cityName.trim(),
      if (user.provinceName.trim().isNotEmpty) user.provinceName.trim(),
    ].join(', ');

    final rows = <({String label, String value})>[
      (label: l10n.profilePhone, value: user.phone),
      (
        label: l10n.profileCnic,
        value: user.cnic.isEmpty ? l10n.notProvided : user.cnic,
      ),
      (
        label: l10n.profileGender,
        value: genderLabel(l10n, user.gender) ?? l10n.notProvided,
      ),
      (label: l10n.profileDob, value: dob),
      (
        label: l10n.profileLocation,
        value: location.isEmpty ? l10n.notProvided : location,
      ),
      (
        label: l10n.profileAddress,
        value: user.address.isEmpty ? l10n.notProvided : user.address,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.profilePersonalInfo,
            style: context.appText.titleMedium.copyWith(
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          for (var index = 0; index < rows.length; index++) ...[
            _ProfileInfoRow(label: rows[index].label, value: rows[index].value),
            if (index != rows.length - 1)
              Divider(
                height: AppSpacing.xl,
                color: colors.outlineVariant.withValues(alpha: 0.6),
              ),
          ],
        ],
      ),
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  const _ProfileInfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 112,
          child: Text(
            label,
            style: context.appText.bodySmall.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: context.appText.bodyMedium.copyWith(color: colors.onSurface),
          ),
        ),
      ],
    );
  }
}
