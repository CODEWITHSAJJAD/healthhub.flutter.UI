import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/localization/locale_viewmodel.dart';
import 'package:healthhub_flutter_ui/core/security/permissions.dart';
import 'package:healthhub_flutter_ui/core/storage/key_value_store.dart';
import 'package:healthhub_flutter_ui/core/storage/session_storage.dart';
import 'package:healthhub_flutter_ui/features/auth/auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/data/mock_auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/data/mock_auth_store.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/dashboard/dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/data/mock_dashboard_api.dart';
import 'package:healthhub_flutter_ui/main.dart';
import 'package:provider/provider.dart';

import 'in_memory_store.dart';

class TestAppHarness {
  TestAppHarness({
    KeyValueStore? store,
    AuthApi? authApi,
    DashboardApi? dashboardApi,
  }) : store = store ?? InMemoryStore() {
    final keyValueStore = this.store;
    sessionStorage = SecureSessionStorage(keyValueStore);
    this.authApi =
        authApi ??
        MockAuthApi(
          store: MockAuthStore(keyValueStore),
          latency: Duration.zero,
        );
    this.dashboardApi =
        dashboardApi ?? MockDashboardApi(latency: Duration.zero);
    localeViewModel = LocaleViewModel(store: keyValueStore);
    sessionViewModel = SessionViewModel(
      authApi: this.authApi,
      storage: sessionStorage,
    );
  }

  final KeyValueStore store;
  late final SessionStorage sessionStorage;
  late final AuthApi authApi;
  late final DashboardApi dashboardApi;
  late final LocaleViewModel localeViewModel;
  late final SessionViewModel sessionViewModel;

  Future<void> init() async {
    await localeViewModel.load();
  }

  Widget build() {
    return MultiProvider(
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
    );
  }
}
