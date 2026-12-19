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

class AdminShell extends StatelessWidget {
  const AdminShell({super.key});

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
          icon: Symbols.dashboard,
          message: l10n.adminHomePlaceholder,
        ),
      );
    }
    if (permissions.can(Permissions.usersView)) {
      addTab(
        label: l10n.navUsers,
        icon: Symbols.groups,
        page: AppPlaceholderPage(
          title: l10n.navUsers,
          icon: Symbols.groups,
          message: l10n.usersPlaceholder,
        ),
      );
    }
    if (permissions.can(Permissions.reportsView)) {
      addTab(
        label: l10n.navReports,
        icon: Symbols.bar_chart,
        page: AppPlaceholderPage(
          title: l10n.navReports,
          icon: Symbols.bar_chart,
          message: l10n.reportsPlaceholder,
        ),
      );
    }
    if (permissions.can(Permissions.settingsManage)) {
      addTab(
        label: l10n.navSettings,
        icon: Symbols.settings,
        page: AppPlaceholderPage(
          title: l10n.navSettings,
          icon: Symbols.settings,
          message: l10n.settingsPlaceholder,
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
