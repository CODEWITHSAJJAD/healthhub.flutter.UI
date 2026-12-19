import 'package:healthhub_flutter_ui/core/storage/key_value_store.dart';

class MockAuthStore {
  MockAuthStore(this._store);

  static const storageKey = 'healthhub_mock_auth_db_v1';

  final KeyValueStore _store;

  Future<String?> read() => _store.read(storageKey);

  Future<void> write(String value) => _store.write(storageKey, value);

  Future<void> clear() => _store.delete(storageKey);
}
