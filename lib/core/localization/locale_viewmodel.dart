import 'package:flutter/widgets.dart';
import 'package:healthhub_flutter_ui/core/storage/key_value_store.dart';

class LocaleViewModel extends ChangeNotifier {
  LocaleViewModel({required KeyValueStore store}) : _store = store;

  static const storageKey = 'healthhub_locale_code';

  final KeyValueStore _store;

  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  bool get isUrdu => _locale.languageCode == 'ur';

  Future<void> load() async {
    try {
      final saved = await _store.read(storageKey);
      if (saved == 'ur' || saved == 'en') {
        _locale = Locale(saved!);
      }
    } catch (_) {
      _locale = const Locale('en');
    }
  }

  Future<void> toggleLanguage() async {
    _locale = Locale(isUrdu ? 'en' : 'ur');
    notifyListeners();
    try {
      await _store.write(storageKey, _locale.languageCode);
    } catch (_) {
      // The language switch still applies for the current session.
    }
  }
}
