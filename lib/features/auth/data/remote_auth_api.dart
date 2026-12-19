import 'package:dio/dio.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/features/auth/auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';

/// Endpoint paths live here so backend contract changes stay in one place.
abstract final class AuthEndpoints {
  static const login = '/auth/login';
  static const signup = '/auth/signup';
  static const refresh = '/auth/refresh';
  static const logout = '/auth/logout';
  static const me = '/auth/me';
  static const completeProfile = '/users/me/profile';
  static const forgotPassword = '/auth/password/forgot';
  static const verifyOtp = '/auth/password/verify-otp';
  static const resetPassword = '/auth/password/reset';
}

class RemoteAuthApi implements AuthApi {
  RemoteAuthApi(this._dio);

  final Dio _dio;

  Options _authOptions(String accessToken) =>
      Options(headers: {'Authorization': 'Bearer $accessToken'});

  Future<Response<dynamic>> _guard(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    }
  }

  Map<String, dynamic> _body(Response<dynamic> response) {
    final data = response.data;
    if (data is Map) {
      final nested = data['data'];
      if (nested is Map) {
        return Map<String, dynamic>.from(nested);
      }
      return Map<String, dynamic>.from(data);
    }
    throw const AppException('Unexpected server response.');
  }

  @override
  Future<AuthSessionModel> login(LoginRequest request) async {
    final response = await _guard(
      () => _dio.post<dynamic>(AuthEndpoints.login, data: request.toJson()),
    );
    return AuthSessionModel.fromJson(_body(response));
  }

  @override
  Future<AuthSessionModel> signup(SignupRequest request) async {
    final response = await _guard(
      () => _dio.post<dynamic>(AuthEndpoints.signup, data: request.toJson()),
    );
    return AuthSessionModel.fromJson(_body(response));
  }

  @override
  Future<AuthSessionModel> restoreSession({
    required String refreshToken,
  }) async {
    final response = await _guard(
      () => _dio.post<dynamic>(
        AuthEndpoints.refresh,
        data: {'refresh_token': refreshToken},
      ),
    );
    return AuthSessionModel.fromJson(_body(response));
  }

  @override
  Future<UserModel> getCurrentUser({required String accessToken}) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        AuthEndpoints.me,
        options: _authOptions(accessToken),
      ),
    );
    return UserModel.fromJson(_body(response));
  }

  @override
  Future<UserModel> completeProfile({
    required String accessToken,
    required CompleteProfileRequest request,
  }) async {
    final response = await _guard(
      () => _dio.put<dynamic>(
        AuthEndpoints.completeProfile,
        data: request.toJson(),
        options: _authOptions(accessToken),
      ),
    );
    return UserModel.fromJson(_body(response));
  }

  @override
  Future<void> logout({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _guard(
      () => _dio.post<dynamic>(
        AuthEndpoints.logout,
        data: {'refresh_token': refreshToken},
        options: _authOptions(accessToken),
      ),
    );
  }

  @override
  Future<OtpChallengeModel> requestPasswordReset({
    required String identifier,
  }) async {
    final response = await _guard(
      () => _dio.post<dynamic>(
        AuthEndpoints.forgotPassword,
        data: {'identifier': identifier},
      ),
    );
    final body = _body(response);
    final expiresRaw = body['expires_at']?.toString();
    return OtpChallengeModel(
      destination: (body['destination'] ?? identifier).toString(),
      expiresAt: expiresRaw == null
          ? DateTime.now().toUtc().add(const Duration(minutes: 10))
          : DateTime.tryParse(expiresRaw) ??
                DateTime.now().toUtc().add(const Duration(minutes: 10)),
      resendAfterSeconds: (body['resend_after_seconds'] as num?)?.toInt() ?? 30,
    );
  }

  @override
  Future<String> verifyPasswordResetOtp({
    required String identifier,
    required String otp,
  }) async {
    final response = await _guard(
      () => _dio.post<dynamic>(
        AuthEndpoints.verifyOtp,
        data: {'identifier': identifier, 'otp': otp},
      ),
    );
    final body = _body(response);
    final token = (body['reset_token'] ?? body['token'] ?? '').toString();
    if (token.isEmpty) {
      throw const AppException('Verification failed. Please try again.');
    }
    return token;
  }

  @override
  Future<void> resetPassword({
    required String resetToken,
    required String newPassword,
  }) async {
    await _guard(
      () => _dio.post<dynamic>(
        AuthEndpoints.resetPassword,
        data: {'reset_token': resetToken, 'new_password': newPassword},
      ),
    );
  }
}
