import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/security/permissions.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_bottom_nav.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_placeholder_page.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_shell.dart';
import 'package:healthhub_flutter_ui/features/auth/screens/profile_screen.dart';
import 'package:healthhub_flutter_ui/features/shell/widgets/role_drawer_builder.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class DoctorShell extends StatelessWidget {
  const DoctorShell({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final permissions = context.watch<PermissionService>();
    final tabs = <Widget>[];
    final navItems = <AppBottomNavItem>[];
    final destinations = <RoleDrawerDestination>[];

    void addTab({
      required String label,
      required IconData icon,
      required Widget page,
    }) {
      final index = tabs.length;
      tabs.add(page);
      navItems.add(AppBottomNavItem(label: label, icon: icon));
      destinations.add(
        RoleDrawerDestination(label: label, icon: icon, index: index),
      );
    }

    if (permissions.can(Permissions.dashboardView)) {
      addTab(
        label: l10n.navHome,
        icon: Symbols.home,
        page: AppPlaceholderPage(
          title: l10n.navHome,
          icon: Symbols.stethoscope,
          message: l10n.doctorHomePlaceholder,
        ),
      );
    }
    if (permissions.can(Permissions.patientsView)) {
      addTab(
        label: l10n.navPatients,
        icon: Symbols.groups,
        page: AppPlaceholderPage(
          title: l10n.navPatients,
          icon: Symbols.groups,
          message: l10n.patientsPlaceholder,
        ),
      );
    }
    if (permissions.can(Permissions.appointmentsView)) {
      addTab(
        label: l10n.navAppointments,
        icon: Symbols.calendar_month,
        page: AppPlaceholderPage(
          title: l10n.navAppointments,
          icon: Symbols.calendar_month,
          message: l10n.appointmentsPlaceholder,
        ),
      );
    }
    addTab(
      label: l10n.navProfile,
      icon: Symbols.person,
      page: const ProfileScreen(),
    );

    return AppShell(
      tabs: tabs,
      navItems: navItems,
      drawerBuilder: (drawerContext, selectedIndex, selectTab) {
        return buildRoleDrawer(
          context: drawerContext,
          destinations: destinations,
          selectedIndex: selectedIndex,
          selectTab: selectTab,
          onSettings: () {
            ScaffoldMessenger.of(drawerContext)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(l10n.settingsPlaceholder)));
          },
        );
      },
    );
  }
}
