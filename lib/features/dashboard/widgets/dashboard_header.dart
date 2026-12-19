import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_avatar.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.user,
    required this.onNotifications,
    this.locationDistanceKm,
  });

  final UserModel user;
  final VoidCallback onNotifications;
  final double? locationDistanceKm;

  String _greeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return l10n.greetingMorning(user.firstName);
    }
    if (hour < 17) {
      return l10n.greetingAfternoon(user.firstName);
    }
    return l10n.greetingEvening(user.firstName);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    final city = user.cityName.trim().isNotEmpty
        ? user.cityName.trim()
        : user.provinceName.trim().isNotEmpty
        ? user.provinceName.trim()
        : l10n.notProvided;
    final distance = locationDistanceKm;
    final locationText = distance == null
        ? city
        : l10n.dashboardLocation(city, distance.toStringAsFixed(1));

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.lg,
        AppSpacing.page,
        AppSpacing.md,
      ),
      child: Row(
        children: [
          Tooltip(
            message: l10n.drawerOpenTooltip,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Scaffold.of(context).openDrawer(),
              child: AppAvatar(name: user.displayName, radius: 22),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Symbols.location_on, size: 16, color: colors.primary),
                    const SizedBox(width: AppSpacing.xs),
                    Flexible(
                      child: Text(
                        locationText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.appText.labelMedium.copyWith(
                          color: colors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  _greeting(l10n),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.appText.headlineMobile.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Tooltip(
            message: l10n.notificationsTooltip,
            child: Material(
              color: colors.surfaceContainerLow,
              shape: CircleBorder(
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onNotifications,
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Symbols.notifications,
                        size: 20,
                        color: colors.onSurface,
                      ),
                      Positioned(
                        top: 9,
                        right: 10,
                        child: Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
