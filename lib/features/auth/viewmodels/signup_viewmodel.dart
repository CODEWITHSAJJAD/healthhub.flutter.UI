import 'package:flutter/foundation.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';

class SignupViewModel extends ChangeNotifier {
  SignupViewModel({required SessionViewModel session}) : _session = session;

  final SessionViewModel _session;

  bool loading = false;
  String? error;
  Map<String, String> fieldErrors = const {};
  bool _disposed = false;

  Future<bool> signup({
    required UserRole role,
    required String email,
    required String phone,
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
      final normalizedPhone = Validators.normalizePhone(phone) ?? phone.trim();
      await _session.signup(
        SignupRequest(
          role: role,
          email: email.trim().toLowerCase(),
          phone: normalizedPhone,
          password: password,
        ),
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
