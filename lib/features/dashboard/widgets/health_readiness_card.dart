import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/dashboard/models/patient_dashboard_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/widgets/vital_metric_tile.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';

class HealthReadinessCard extends StatelessWidget {
  const HealthReadinessCard({super.key, required this.readiness});

  final HealthReadinessModel readiness;

  String _vitalLabel(AppLocalizations l10n, VitalType type) {
    switch (type) {
      case VitalType.heartRate:
        return l10n.vitalHeartRate;
      case VitalType.bloodO2:
        return l10n.vitalBloodO2;
      case VitalType.temperature:
        return l10n.vitalTemp;
    }
  }

  String _vitalValue(AppLocalizations l10n, VitalMetricModel vital) {
    switch (vital.type) {
      case VitalType.heartRate:
        return l10n.vitalHeartRateValue(vital.value.round());
      case VitalType.bloodO2:
        return l10n.vitalBloodO2Value(vital.value.round());
      case VitalType.temperature:
        final value = vital.value;
        final formatted = value == value.roundToDouble()
            ? value.round().toString()
            : value.toStringAsFixed(1);
        return l10n.vitalTempValue(formatted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(Symbols.ecg_heart, size: 20, color: colors.primary),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.healthReadinessTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.appText.titleMedium.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.healthReadinessSynced(readiness.syncedMinutesAgo),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.appText.bodySmall.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  l10n.healthOptimalBadge(readiness.score),
                  style: context.appText.monoSmall.copyWith(
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (readiness.vitals.isNotEmpty)
            Row(
              children: [
                for (
                  var index = 0;
                  index < readiness.vitals.length;
                  index++
                ) ...[
                  if (index > 0) const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: VitalMetricTile(
                      label: _vitalLabel(l10n, readiness.vitals[index].type),
                      value: _vitalValue(l10n, readiness.vitals[index]),
                    ),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}
