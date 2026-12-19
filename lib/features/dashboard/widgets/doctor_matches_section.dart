import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/dashboard/models/patient_dashboard_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/widgets/doctor_match_card.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';

class DoctorMatchesSection extends StatelessWidget {
  const DoctorMatchesSection({
    super.key,
    required this.doctors,
    required this.onSeeAll,
    required this.onBook,
  });

  final List<DoctorMatchModel> doctors;
  final VoidCallback onSeeAll;
  final void Function(DoctorMatchModel doctor) onBook;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.bestMatchesTitle,
                    style: context.appText.headlineMedium.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.bestMatchesSubtitle,
                    style: context.appText.bodySmall.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            TextButton(onPressed: onSeeAll, child: Text(l10n.seeAll)),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        if (doctors.isEmpty)
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Text(
              l10n.noResults,
              textAlign: TextAlign.center,
              style: context.appText.bodyMedium.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          )
        else
          for (var index = 0; index < doctors.length; index++) ...[
            if (index > 0) const SizedBox(height: AppSpacing.md),
            DoctorMatchCard(
              doctor: doctors[index],
              onBook: () => onBook(doctors[index]),
            ),
          ],
      ],
    );
  }
}
