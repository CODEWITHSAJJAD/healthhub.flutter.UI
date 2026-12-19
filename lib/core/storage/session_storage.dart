import 'package:healthhub_flutter_ui/core/storage/key_value_store.dart';

abstract class SessionStorage {
  Future<String?> readAccessToken();

  Future<String?> readRefreshToken();

  Future<void> writeTokens({
    required String accessToken,
    required String refreshToken,
  });

  Future<void> clear();
}

class SecureSessionStorage implements SessionStorage {
  SecureSessionStorage(this._store);

  static const _accessTokenKey = 'healthhub_session_access_token';
  static const _refreshTokenKey = 'healthhub_session_refresh_token';

  final KeyValueStore _store;

  @override
  Future<String?> readAccessToken() => _store.read(_accessTokenKey);

  @override
  Future<String?> readRefreshToken() => _store.read(_refreshTokenKey);

  @override
  Future<void> writeTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _store.write(_accessTokenKey, accessToken);
    await _store.write(_refreshTokenKey, refreshToken);
  }

  @override
  Future<void> clear() async {
    await _store.delete(_accessTokenKey);
    await _store.delete(_refreshTokenKey);
  }
}
