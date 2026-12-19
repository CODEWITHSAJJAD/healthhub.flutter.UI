import 'package:flutter/foundation.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';

class LoginViewModel extends ChangeNotifier {
  LoginViewModel({required SessionViewModel session}) : _session = session;

  final SessionViewModel _session;

  bool loading = false;
  String? error;
  Map<String, String> fieldErrors = const {};
  bool _disposed = false;

  Future<bool> login({
    required String identifier,
    required String password,
  }) async {
    if (loading) {
      return false;
    }
    loading = true;
    error = null;
    fieldErrors = const {};
    _notify();

    try {
      final normalized =
          Validators.normalizeIdentifier(identifier) ?? identifier.trim();
      await _session.login(
        LoginRequest(identifier: normalized, password: password),
      );
      return true;
    } on AppException catch (exception) {
      error = exception.message;
      fieldErrors = exception.fieldErrors;
      return false;
    } catch (_) {
      error = 'Something went wrong. Please try again.';
      return false;
    } finally {
      loading = false;
      _notify();
    }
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
