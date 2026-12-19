import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/security/permissions.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_bottom_nav.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_placeholder_page.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_shell.dart';
import 'package:healthhub_flutter_ui/features/auth/screens/profile_screen.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/dashboard/dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/screens/patient_dashboard_screen.dart';
import 'package:healthhub_flutter_ui/features/dashboard/viewmodels/dashboard_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/shell/widgets/role_drawer_builder.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class PatientShell extends StatefulWidget {
  const PatientShell({super.key});

  @override
  State<PatientShell> createState() => _PatientShellState();
}

class _PatientShellState extends State<PatientShell> {
  final _tabController = AppShellController();
  final _dashboardKey = GlobalKey<PatientDashboardScreenState>();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final permissions = context.watch<PermissionService>();
    final user = context.watch<SessionViewModel>().user;
    if (user == null) {
      return const SizedBox.shrink();
    }

    return ChangeNotifierProvider<DashboardViewModel>(
      create: (ctx) =>
          DashboardViewModel(api: ctx.read<DashboardApi>(), user: user)..load(),
      child: Builder(
        builder: (context) {
          final tabs = <Widget>[];
          final navItems = <AppBottomNavItem>[];
          final destinations = <RoleDrawerDestination>[];
          int? doctorsIndex;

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
              page: PatientDashboardScreen(
                key: _dashboardKey,
                onSeeAllDoctors: () {
                  final index = doctorsIndex;
                  if (index != null) {
                    _tabController.selectTab(index);
                  }
                },
              ),
            );
          }

          if (permissions.can(Permissions.appointmentsBook)) {
            doctorsIndex = tabs.length;
            addTab(
              label: l10n.navDoctors,
              icon: Symbols.stethoscope,
              page: AppPlaceholderPage(
                title: l10n.navDoctors,
                icon: Symbols.stethoscope,
                message: l10n.doctorsPlaceholder,
              ),
            );
          }

          if (permissions.can(Permissions.appointmentsView)) {
            addTab(
              label: l10n.navVisits,
              icon: Symbols.calendar_month,
              page: AppPlaceholderPage(
                title: l10n.navVisits,
                icon: Symbols.calendar_month,
                message: l10n.visitsPlaceholder,
              ),
            );
          }

          addTab(
            label: l10n.navProfile,
            icon: Symbols.person,
            page: const ProfileScreen(),
          );

          final centerIndex = (navItems.length / 2).round();
          navItems.insert(
            centerIndex.clamp(0, navItems.length),
            AppBottomNavItem(
              label: l10n.navAi,
              icon: Symbols.auto_awesome,
              isCenterAction: true,
            ),
          );

          return AppShell(
            controller: _tabController,
            tabs: tabs,
            navItems: navItems,
            onCenterAction: (selectTab) {
              selectTab(0);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _dashboardKey.currentState?.focusTriage();
              });
            },
            drawerBuilder: (drawerContext, selectedIndex, selectTab) {
              return buildRoleDrawer(
                context: drawerContext,
                destinations: destinations,
                selectedIndex: selectedIndex,
                selectTab: selectTab,
                onSettings: () {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(content: Text(l10n.settingsPlaceholder)),
                    );
                },
              );
            },
          );
        },
      ),
    );
  }
}
