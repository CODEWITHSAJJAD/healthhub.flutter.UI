import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';

/// Contract used by all auth ViewModels.
///
/// `MockAuthApi` is active by default. `RemoteAuthApi` implements the same
/// contract with Dio so screens do not need to change when the backend is ready.
abstract class AuthApi {
  Future<AuthSessionModel> login(LoginRequest request);

  Future<AuthSessionModel> signup(SignupRequest request);

  Future<AuthSessionModel> restoreSession({required String refreshToken});

  Future<UserModel> getCurrentUser({required String accessToken});

  Future<UserModel> completeProfile({
    required String accessToken,
    required CompleteProfileRequest request,
  });

  Future<void> logout({
    required String accessToken,
    required String refreshToken,
  });

  Future<OtpChallengeModel> requestPasswordReset({required String identifier});

  Future<String> verifyPasswordResetOtp({
    required String identifier,
    required String otp,
  });

  Future<void> resetPassword({
    required String resetToken,
    required String newPassword,
  });
}
