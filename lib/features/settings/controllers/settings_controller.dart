import 'package:flutter/foundation.dart';

import '../../../core/services/local_storage_service.dart';

class SettingsController extends ChangeNotifier {
  SettingsController({LocalStorageService? storage})
    : _storage = storage ?? LocalStorageService();

  static const String _hapticsKey = 'settings.haptics_enabled';
  static const String _removalAnimationsKey =
      'settings.removal_animations_enabled';
  static const String _skipCountdownKey = 'settings.skip_countdown_enabled';

  final LocalStorageService _storage;

  bool _isLoaded = false;
  bool _hapticsEnabled = true;
  bool _removalAnimationsEnabled = true;
  bool _skipCountdownEnabled = false;

  bool get isLoaded => _isLoaded;
  bool get hapticsEnabled => _hapticsEnabled;
  bool get removalAnimationsEnabled => _removalAnimationsEnabled;
  bool get skipCountdownEnabled => _skipCountdownEnabled;

  Future<void> load() async {
    _hapticsEnabled = await _storage.getBool(_hapticsKey, fallback: true);
    _removalAnimationsEnabled = await _storage.getBool(
      _removalAnimationsKey,
      fallback: true,
    );
    _skipCountdownEnabled = await _storage.getBool(
      _skipCountdownKey,
      fallback: false,
    );
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> setHapticsEnabled(bool value) async {
    if (_hapticsEnabled == value) {
      return;
    }
    _hapticsEnabled = value;
    notifyListeners();
    await _storage.setBool(_hapticsKey, value);
  }

  Future<void> setRemovalAnimationsEnabled(bool value) async {
    if (_removalAnimationsEnabled == value) {
      return;
    }
    _removalAnimationsEnabled = value;
    notifyListeners();
    await _storage.setBool(_removalAnimationsKey, value);
  }

  Future<void> setSkipCountdownEnabled(bool value) async {
    if (_skipCountdownEnabled == value) {
      return;
    }
    _skipCountdownEnabled = value;
    notifyListeners();
    await _storage.setBool(_skipCountdownKey, value);
  }
}
