import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/api_client.dart';
import 'package:healthhub_flutter_ui/core/localization/locale_viewmodel.dart';
import 'package:healthhub_flutter_ui/core/security/permissions.dart';
import 'package:healthhub_flutter_ui/core/storage/key_value_store.dart';
import 'package:healthhub_flutter_ui/core/storage/session_storage.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/admin/screens/admin_shell.dart';
import 'package:healthhub_flutter_ui/features/auth/auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/data/mock_auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/data/mock_auth_store.dart';
import 'package:healthhub_flutter_ui/features/auth/data/remote_auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/auth/screens/login_screen.dart';
import 'package:healthhub_flutter_ui/features/auth/screens/profile_setup_screen.dart';
import 'package:healthhub_flutter_ui/features/auth/screens/splash_screen.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/dashboard/dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/data/mock_dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/data/remote_dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/screens/patient_shell.dart';
import 'package:healthhub_flutter_ui/features/doctor/screens/doctor_shell.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final store = SecureKeyValueStore();
  final sessionStorage = SecureSessionStorage(store);
  final localeViewModel = LocaleViewModel(store: store);
  await localeViewModel.load();

  const authSource = String.fromEnvironment(
    'AUTH_SOURCE',
    defaultValue: 'mock',
  );
  const dashboardSource = String.fromEnvironment(
    'DASHBOARD_SOURCE',
    defaultValue: 'mock',
  );
  final usesRemote = authSource == 'remote' || dashboardSource == 'remote';

  if (usesRemote) {
    ApiClient.instance.init(tokenStorage: sessionStorage);
  }

  final AuthApi authApi = authSource == 'remote'
      ? RemoteAuthApi(ApiClient.instance.client)
      : MockAuthApi(store: MockAuthStore(store));
  final DashboardApi dashboardApi = dashboardSource == 'remote'
      ? RemoteDashboardApi(ApiClient.instance.client)
      : MockDashboardApi();

  final sessionViewModel = SessionViewModel(
    authApi: authApi,
    storage: sessionStorage,
  );
  if (usesRemote) {
    ApiClient.instance.setSessionExpiredHandler(
      sessionViewModel.handleSessionExpired,
    );
  }

  runApp(
    MultiProvider(
      providers: [
        Provider<KeyValueStore>.value(value: store),
        Provider<SessionStorage>.value(value: sessionStorage),
        Provider<AuthApi>.value(value: authApi),
        Provider<DashboardApi>.value(value: dashboardApi),
        ChangeNotifierProvider<LocaleViewModel>.value(value: localeViewModel),
        ChangeNotifierProvider<SessionViewModel>.value(value: sessionViewModel),
        ProxyProvider<SessionViewModel, PermissionService>(
          update: (_, session, _) => PermissionService(session),
        ),
      ],
      child: const HealthHubApp(),
    ),
  );
}

class HealthHubApp extends StatefulWidget {
  const HealthHubApp({super.key});

  @override
  State<HealthHubApp> createState() => _HealthHubAppState();
}

class _HealthHubAppState extends State<HealthHubApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  SessionViewModel? _session;
  String? _sessionSignature;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final session = context.read<SessionViewModel>();
    if (!identical(session, _session)) {
      _session?.removeListener(_handleSessionChanged);
      _session = session;
      _sessionSignature = _signatureOf(session);
      session.addListener(_handleSessionChanged);
    }
  }

  String _signatureOf(SessionViewModel session) {
    final user = session.user;
    return '${session.status.name}|${user?.id}|${user?.profileComplete}';
  }

  void _handleSessionChanged() {
    final session = _session;
    if (session == null) {
      return;
    }
    final nextSignature = _signatureOf(session);
    if (nextSignature == _sessionSignature) {
      return;
    }
    _sessionSignature = nextSignature;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigatorKey.currentState?.popUntil((route) => route.isFirst);
    });
  }

  @override
  void dispose() {
    _session?.removeListener(_handleSessionChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localeViewModel = context.watch<LocaleViewModel>();
    return MaterialApp(
      navigatorKey: _navigatorKey,
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      locale: localeViewModel.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: const SessionGate(),
    );
  }
}

class SessionGate extends StatefulWidget {
  const SessionGate({super.key});

  @override
  State<SessionGate> createState() => _SessionGateState();
}

class _SessionGateState extends State<SessionGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<SessionViewModel>().restoreSession();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionViewModel>();
    switch (session.status) {
      case SessionStatus.restoring:
        return const SplashScreen();
      case SessionStatus.unauthenticated:
        return const LoginScreen();
      case SessionStatus.authenticated:
        if (session.needsProfileSetup) {
          return const ProfileSetupScreen();
        }
        switch (session.user!.role) {
          case UserRole.doctor:
            return const DoctorShell();
          case UserRole.admin:
            return const AdminShell();
          case UserRole.patient:
            return const PatientShell();
        }
    }
  }
}
