import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:healthhub_flutter_ui/core/storage/session_storage.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';

class ApiClient {
  ApiClient._();

  static final ApiClient instance = ApiClient._();

  static String resolveBaseUrl() {
    const fromEnv = String.fromEnvironment('API_BASE_URL');
    if (fromEnv.isNotEmpty) {
      return fromEnv;
    }
    if (kIsWeb) {
      return 'https://localhost:7000/api';
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'https://10.0.2.2:7000/api';
    }
    return 'https://localhost:7000/api';
  }

  Dio? _dio;
  Dio? _refreshDio;
  SessionStorage? _tokenStorage;
  Future<bool>? _refreshInFlight;
  VoidCallback? _onSessionExpired;

  Dio get client {
    final dio = _dio;
    if (dio == null) {
      throw StateError('ApiClient.init must be called before using Dio.');
    }
    return dio;
  }

  void init({required SessionStorage tokenStorage, String? baseUrl}) {
    _tokenStorage = tokenStorage;
    _refreshInFlight = null;

    final options = BaseOptions(
      baseUrl: baseUrl ?? resolveBaseUrl(),
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: const {'Accept': 'application/json'},
    );
    final dio = Dio(options);
    // Refresh uses a separate client to avoid waiting on the queued interceptor.
    _refreshDio = Dio(options);

    dio.interceptors.add(
      QueuedInterceptorsWrapper(
        onRequest: (options, handler) async {
          if (!options.headers.containsKey('Authorization')) {
            final token = await _tokenStorage?.readAccessToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          final options = error.requestOptions;
          final status = error.response?.statusCode;
          final retried = options.extra['_authRetried'] == true;

          if (status != 401 || _isPublicAuthPath(options.path)) {
            handler.next(error);
            return;
          }

          if (retried) {
            await _expireSession();
            handler.next(error);
            return;
          }

          final refreshed = await _refreshTokens();
          if (!refreshed) {
            handler.next(error);
            return;
          }

          final accessToken = await _tokenStorage?.readAccessToken();
          if (accessToken == null || accessToken.isEmpty) {
            await _expireSession();
            handler.next(error);
            return;
          }

          options.extra['_authRetried'] = true;
          options.headers['Authorization'] = 'Bearer $accessToken';
          try {
            final response = await dio.fetch<dynamic>(options);
            handler.resolve(response);
          } on DioException catch (retryError) {
            if (retryError.response?.statusCode == 401) {
              await _expireSession();
            }
            handler.next(retryError);
          }
        },
      ),
    );

    _dio = dio;
  }

  void setSessionExpiredHandler(VoidCallback? handler) {
    _onSessionExpired = handler;
  }

  bool _isPublicAuthPath(String path) {
    return path.contains('/auth/login') ||
        path.contains('/auth/signup') ||
        path.contains('/auth/refresh') ||
        path.contains('/auth/password/');
  }

  Future<bool> _refreshTokens() {
    final existing = _refreshInFlight;
    if (existing != null) {
      return existing;
    }
    final future = _performRefresh();
    _refreshInFlight = future;
    unawaited(future.whenComplete(() => _refreshInFlight = null));
    return future;
  }

  Future<bool> _performRefresh() async {
    final dio = _refreshDio;
    final storage = _tokenStorage;
    if (dio == null || storage == null) {
      return false;
    }
    final refreshToken = await storage.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      await _expireSession();
      return false;
    }

    try {
      final response = await dio.post<dynamic>(
        '/auth/refresh',
        data: {'refresh_token': refreshToken},
        options: Options(headers: {'Authorization': null}),
      );
      final data = response.data;
      final body = data is Map && data['data'] is Map
          ? Map<String, dynamic>.from(data['data'] as Map)
          : Map<String, dynamic>.from(data as Map);
      final session = AuthSessionModel.fromJson(body);
      if (session.accessToken.isEmpty || session.refreshToken.isEmpty) {
        await _expireSession();
        return false;
      }
      await storage.writeTokens(
        accessToken: session.accessToken,
        refreshToken: session.refreshToken,
      );
      return true;
    } on DioException {
      await _expireSession();
      return false;
    } catch (_) {
      await _expireSession();
      return false;
    }
  }

  Future<void> _expireSession() async {
    await _tokenStorage?.clear();
    _onSessionExpired?.call();
  }
}
