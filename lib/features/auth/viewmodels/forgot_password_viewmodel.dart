import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/features/auth/auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';

enum ForgotPasswordStep { identifier, otp, reset, success }

class ForgotPasswordViewModel extends ChangeNotifier {
  ForgotPasswordViewModel({required AuthApi authApi}) : _authApi = authApi;

  final AuthApi _authApi;

  ForgotPasswordStep step = ForgotPasswordStep.identifier;
  bool loading = false;
  String? error;
  Map<String, String> fieldErrors = const {};
  String identifier = '';
  OtpChallengeModel? challenge;
  int secondsRemaining = 0;
  String? _resetToken;
  Timer? _timer;
  bool _disposed = false;

  Future<bool> requestCode(String rawIdentifier) async {
    if (loading) {
      return false;
    }
    final normalized = Validators.normalizeIdentifier(rawIdentifier);
    if (normalized == null) {
      error = 'Enter a valid email or phone.';
      fieldErrors = const {'identifier': 'Enter a valid email or phone.'};
      _notify();
      return false;
    }

    loading = true;
    error = null;
    fieldErrors = const {};
    _notify();

    try {
      final result = await _authApi.requestPasswordReset(
        identifier: normalized,
      );
      identifier = normalized;
      challenge = result;
      step = ForgotPasswordStep.otp;
      _startResendTimer(result.resendAfterSeconds);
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

  Future<void> resendCode() async {
    if (loading || secondsRemaining > 0) {
      return;
    }
    loading = true;
    error = null;
    fieldErrors = const {};
    _notify();

    try {
      final result = await _authApi.requestPasswordReset(
        identifier: identifier,
      );
      challenge = result;
      _startResendTimer(result.resendAfterSeconds);
    } on AppException catch (exception) {
      error = exception.message;
    } catch (_) {
      error = 'Something went wrong. Please try again.';
    } finally {
      loading = false;
      _notify();
    }
  }

  Future<bool> verifyOtp(String otp) async {
    if (loading) {
      return false;
    }
    loading = true;
    error = null;
    fieldErrors = const {};
    _notify();

    try {
      _resetToken = await _authApi.verifyPasswordResetOtp(
        identifier: identifier,
        otp: otp,
      );
      step = ForgotPasswordStep.reset;
      _cancelTimer();
      return true;
    } on AppException catch (exception) {
      error = exception.message;
      fieldErrors = exception.fieldErrors.isEmpty
          ? {'otp': exception.message}
          : exception.fieldErrors;
      return false;
    } catch (_) {
      error = 'Something went wrong. Please try again.';
      return false;
    } finally {
      loading = false;
      _notify();
    }
  }

  Future<bool> resetPassword(String newPassword) async {
    if (loading) {
      return false;
    }
    final token = _resetToken;
    if (token == null) {
      error = 'Reset session expired. Start again.';
      _notify();
      return false;
    }

    loading = true;
    error = null;
    fieldErrors = const {};
    _notify();

    try {
      await _authApi.resetPassword(resetToken: token, newPassword: newPassword);
      step = ForgotPasswordStep.success;
      return true;
    } on AppException catch (exception) {
      error = exception.message;
      fieldErrors = exception.fieldErrors.isEmpty
          ? {'password': exception.message}
          : exception.fieldErrors;
      return false;
    } catch (_) {
      error = 'Something went wrong. Please try again.';
      return false;
    } finally {
      loading = false;
      _notify();
    }
  }

  void backToIdentifier() {
    _cancelTimer();
    step = ForgotPasswordStep.identifier;
    challenge = null;
    _resetToken = null;
    error = null;
    fieldErrors = const {};
    secondsRemaining = 0;
    _notify();
  }

  void _startResendTimer(int seconds) {
    _cancelTimer();
    secondsRemaining = seconds;
    if (seconds <= 0) {
      return;
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining <= 1) {
        secondsRemaining = 0;
        timer.cancel();
      } else {
        secondsRemaining -= 1;
      }
      _notify();
    });
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelTimer();
    super.dispose();
  }
}
