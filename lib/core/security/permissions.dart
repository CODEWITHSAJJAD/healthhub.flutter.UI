import 'package:flutter/widgets.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:provider/provider.dart';

abstract final class Permissions {
  static const dashboardView = 'dashboard.view';
  static const usersView = 'users.view';
  static const usersManage = 'users.manage';
  static const reportsView = 'reports.view';
  static const appointmentsView = 'appointments.view';
  static const appointmentsManage = 'appointments.manage';
  static const appointmentsBook = 'appointments.book';
  static const patientsView = 'patients.view';
  static const settingsManage = 'settings.manage';
}

class PermissionService {
  PermissionService(this.session);

  final SessionViewModel session;

  bool can(String permission) => session.permissions.contains(permission);
}

class PermissionGate extends StatelessWidget {
  const PermissionGate({
    super.key,
    required this.permission,
    required this.child,
    this.fallback,
  });

  final String permission;
  final Widget child;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final allowed = context.watch<PermissionService>().can(permission);
    return allowed ? child : (fallback ?? const SizedBox.shrink());
  }
}
