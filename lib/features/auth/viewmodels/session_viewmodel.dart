import 'package:flutter/foundation.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/core/storage/session_storage.dart';
import 'package:healthhub_flutter_ui/features/auth/auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';

enum SessionStatus { restoring, unauthenticated, authenticated }

class SessionViewModel extends ChangeNotifier {
  SessionViewModel({
    required AuthApi authApi,
    required SessionStorage storage,
    VoidCallback? onClearCaches,
  }) : _authApi = authApi,
       _storage = storage,
       _onClearCaches = onClearCaches;

  final AuthApi _authApi;
  final SessionStorage _storage;
  final VoidCallback? _onClearCaches;

  SessionStatus _status = SessionStatus.restoring;
  UserModel? _user;
  String? _error;
  bool _disposed = false;

  SessionStatus get status => _status;

  UserModel? get user => _user;

  String? get error => _error;

  bool get isAuthenticated =>
      _status == SessionStatus.authenticated && _user != null;

  bool get needsProfileSetup => isAuthenticated && !_user!.profileComplete;

  List<String> get permissions => _user?.permissions ?? const [];

  bool can(String permission) => permissions.contains(permission);

  Future<void> restoreSession() async {
    _status = SessionStatus.restoring;
    _error = null;
    _notify();

    try {
      final refreshToken = await _storage.readRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        _setUnauthenticated();
        return;
      }
      final session = await _authApi.restoreSession(refreshToken: refreshToken);
      await _applySession(session);
    } catch (_) {
      await _storage.clear();
      _setUnauthenticated();
    }
  }

  Future<void> login(LoginRequest request) async {
    final session = await _authApi.login(request);
    await _applySession(session);
  }

  Future<void> signup(SignupRequest request) async {
    final session = await _authApi.signup(request);
    await _applySession(session);
  }

  Future<void> completeProfile(CompleteProfileRequest request) async {
    final accessToken = await _storage.readAccessToken();
    if (accessToken == null || accessToken.isEmpty) {
      throw const AppException(
        'Session expired. Please login again.',
        type: AppExceptionType.unauthorized,
      );
    }
    final updated = await _authApi.completeProfile(
      accessToken: accessToken,
      request: request,
    );
    _user = updated;
    _status = SessionStatus.authenticated;
    _notify();
  }

  Future<void> logout() async {
    final accessToken = await _storage.readAccessToken();
    final refreshToken = await _storage.readRefreshToken();
    try {
      if (accessToken != null &&
          accessToken.isNotEmpty &&
          refreshToken != null &&
          refreshToken.isNotEmpty) {
        await _authApi.logout(
          accessToken: accessToken,
          refreshToken: refreshToken,
        );
      }
    } catch (_) {
      // Logout must clear local state even when the backend is unreachable.
    } finally {
      await _clearLocalSession();
    }
  }

  Future<void> handleSessionExpired() async {
    await _clearLocalSession();
  }

  Future<void> _applySession(AuthSessionModel session) async {
    await _storage.writeTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    _user = session.user;
    _status = SessionStatus.authenticated;
    _error = null;
    _notify();
  }

  Future<void> _clearLocalSession() async {
    await _storage.clear();
    _onClearCaches?.call();
    _setUnauthenticated();
  }

  void _setUnauthenticated() {
    _user = null;
    _status = SessionStatus.unauthenticated;
    _error = null;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
