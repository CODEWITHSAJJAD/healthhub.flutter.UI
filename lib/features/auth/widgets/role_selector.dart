import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';

class RoleSelector extends StatelessWidget {
  const RoleSelector({
    super.key,
    required this.selectedRole,
    required this.onSelected,
    this.errorText,
    this.enabled = true,
  });

  final UserRole? selectedRole;
  final ValueChanged<UserRole> onSelected;
  final String? errorText;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.signupRoleLabel,
          style: context.appText.labelLarge.copyWith(color: colors.onSurface),
        ),
        const SizedBox(height: AppSpacing.sm),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _RoleCard(
                  icon: Symbols.stethoscope,
                  title: l10n.roleDoctor,
                  description: l10n.roleDoctorDescription,
                  selected: selectedRole == UserRole.doctor,
                  enabled: enabled,
                  onTap: () => onSelected(UserRole.doctor),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _RoleCard(
                  icon: Symbols.favorite,
                  title: l10n.rolePatient,
                  description: l10n.rolePatientDescription,
                  selected: selectedRole == UserRole.patient,
                  enabled: enabled,
                  onTap: () => onSelected(UserRole.patient),
                ),
              ),
            ],
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            errorText!,
            style: context.appText.bodySmall.copyWith(color: colors.error),
          ),
        ],
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      label: '$title, $description',
      child: Material(
        color: selected
            ? colors.secondaryContainer.withValues(alpha: 0.55)
            : colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: enabled ? onTap : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: selected ? colors.primary : colors.outlineVariant,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: selected
                            ? colors.primary
                            : colors.surfaceContainerLow,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        icon,
                        size: 19,
                        color: selected ? colors.onPrimary : colors.primary,
                      ),
                    ),
                    const Spacer(),
                    if (selected)
                      Icon(
                        Symbols.check_circle,
                        size: 20,
                        color: colors.primary,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  title,
                  style: context.appText.titleMedium.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  description,
                  style: context.appText.bodySmall.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
