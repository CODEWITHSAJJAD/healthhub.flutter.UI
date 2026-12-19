import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/utils/label_helpers.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_drawer.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class RoleDrawerDestination {
  const RoleDrawerDestination({
    required this.label,
    required this.icon,
    required this.index,
  });

  final String label;
  final IconData icon;
  final int index;
}

Widget buildRoleDrawer({
  required BuildContext context,
  required List<RoleDrawerDestination> destinations,
  required int selectedIndex,
  required void Function(int index) selectTab,
  required VoidCallback onSettings,
}) {
  final l10n = AppLocalizations.of(context);
  final session = context.read<SessionViewModel>();
  final user = session.user;
  final userName = user?.displayName ?? '';
  final userEmail = user?.email ?? '';
  final role = user?.role ?? UserRole.patient;

  return AppDrawer(
    userName: userName,
    userEmail: userEmail,
    roleLabel: roleLabel(l10n, role),
    logoutLabel: l10n.drawerLogout,
    onLogout: session.logout,
    items: [
      for (final destination in destinations)
        AppDrawerItem(
          label: destination.label,
          icon: destination.icon,
          selected: destination.index == selectedIndex,
          onTap: () => selectTab(destination.index),
        ),
      AppDrawerItem(
        label: l10n.drawerSettings,
        icon: Symbols.settings,
        onTap: onSettings,
      ),
    ],
  );
}
