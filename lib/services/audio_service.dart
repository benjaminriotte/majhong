import 'dart:async';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart' as ap;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:just_audio/just_audio.dart';

import '../core/services/local_storage_service.dart';
import '../features/settings/controllers/settings_controller.dart';

class AudioService extends ChangeNotifier with WidgetsBindingObserver {
  AudioService({LocalStorageService? storage})
    : _storage = storage ?? LocalStorageService(),
      _musicPlayer = AudioPlayer(),
      _audioContext = ap.AudioContextConfig(
        focus: ap.AudioContextConfigFocus.mixWithOthers,
      ).build();

  static const String _musicVolumeKey = 'audio.music_volume';
  static const String _sfxVolumeKey = 'audio.sfx_volume';
  static const String _mutedKey = 'audio.muted';

  static const double _defaultMusicVolume = 0.35;
  static const double _defaultSfxVolume = 0.75;

  static const String _musicLoopAsset = 'audio/music/zen_lofi_loop_active_v3.mp3';
  static const String _tileSelectAsset =
      'audio/sfx/tile_select_active_v3.wav';
  static const String _tileMatchAsset = 'audio/sfx/tile_match_active_v4.ogg';
  static const String _tileInvalidAsset =
      'audio/sfx/tile_invalid_active_v3.wav';
  static const String _comboAsset = 'audio/sfx/combo_soft_active_v3.wav';
  static const String _victoryAsset =
      'audio/sfx/victory_chime_active_v3.wav';
  static const String _hintAsset = 'audio/sfx/hint_soft_active_v3.wav';
  static const String _menuTapAsset = 'audio/sfx/menu_tap_soft_active_v3.wav';
  static const String _menuConfirmAsset =
      'audio/sfx/menu_confirm_soft_active_v3.wav';
  static const String _menuBackAsset =
      'audio/sfx/menu_back_soft_active_v3.wav';

  final LocalStorageService _storage;
  final AudioPlayer _musicPlayer;
  final ap.AudioContext _audioContext;
  final Random _random = Random();

  SettingsController? _settings;
  VoidCallback? _settingsListener;

  Future<void>? _initFuture;
  bool _isDisposed = false;
  bool _musicPrepared = false;
  bool _musicUnavailable = false;
  bool _wantsBackgroundMusic = false;
  bool _musicPausedByLifecycle = false;

  double _musicVolume = _defaultMusicVolume;
  double _sfxVolume = _defaultSfxVolume;
  bool _muted = false;

  final Map<String, DateTime> _cooldowns = <String, DateTime>{};

  ap.AudioPool? _tileSelectPool;
  ap.AudioPool? _tileMatchPool;
  ap.AudioPool? _tileInvalidPool;
  ap.AudioPool? _comboPool;
  ap.AudioPool? _victoryPool;
  ap.AudioPool? _hintPool;
  ap.AudioPool? _shufflePool;
  ap.AudioPool? _countdownPool;
  ap.AudioPool? _losePool;

  double get musicVolume => _musicVolume;
  double get sfxVolume => _sfxVolume;
  bool get muted => _muted;
  bool get musicEnabled => _settings?.ambientAudioEnabled ?? true;
  bool get sfxEnabled => _settings?.soundEffectsEnabled ?? true;

  Future<void> init() {
    final existing = _initFuture;
    if (existing != null) {
      return existing;
    }

    final future = _initInternal();
    _initFuture = future;
    return future;
  }

  void bindSettings(SettingsController settings) {
    if (identical(_settings, settings)) {
      unawaited(_syncBackgroundMusicState());
      return;
    }

    final previousSettings = _settings;
    final previousListener = _settingsListener;
    if (previousSettings != null && previousListener != null) {
      previousSettings.removeListener(previousListener);
    }

    _settings = settings;
    void onSettingsChanged() {
      unawaited(_syncBackgroundMusicState());
      notifyListeners();
    }

    _settingsListener = onSettingsChanged;
    settings.addListener(onSettingsChanged);
    unawaited(_syncBackgroundMusicState());
  }

  Future<void> playBackgroundMusic() async {
    _wantsBackgroundMusic = true;
    _musicPausedByLifecycle = false;
    await _syncBackgroundMusicState();
  }

  Future<void> stopBackgroundMusic() async {
    _wantsBackgroundMusic = false;
    _musicPausedByLifecycle = false;
    try {
      await _musicPlayer.stop();
    } catch (_) {
      // Missing or invalid assets should not break gameplay.
    }
  }

  Future<void> pauseBackgroundMusic() async {
    try {
      await _musicPlayer.pause();
    } catch (_) {
      // Missing or invalid assets should not break gameplay.
    }
  }

  Future<void> resumeBackgroundMusic() async {
    if (!_wantsBackgroundMusic) {
      return;
    }
    _musicPausedByLifecycle = false;
    await _syncBackgroundMusicState();
  }

  Future<void> playTileSelect({double gain = 1}) {
    return _playPool(
      soundId: 'tile_select',
      cooldown: const Duration(milliseconds: 40),
      baseLevel: 0.42,
      gain: gain,
      poolGetter: () => _tileSelectPool,
      poolSetter: (pool) => _tileSelectPool = pool,
      candidates: const <String>[_tileSelectAsset],
    );
  }

  Future<void> playTileMatch({double gain = 1}) {
    return _playPool(
      soundId: 'tile_match',
      baseLevel: 0.72,
      gain: gain,
      poolGetter: () => _tileMatchPool,
      poolSetter: (pool) => _tileMatchPool = pool,
      candidates: const <String>[_tileMatchAsset],
    );
  }

  Future<void> playInvalidMove({double gain = 1}) {
    return _playPool(
      soundId: 'tile_invalid',
      cooldown: const Duration(milliseconds: 200),
      baseLevel: 0.36,
      gain: gain,
      poolGetter: () => _tileInvalidPool,
      poolSetter: (pool) => _tileInvalidPool = pool,
      candidates: const <String>[_tileInvalidAsset],
    );
  }

  Future<void> playCombo({double gain = 1}) {
    return _playPool(
      soundId: 'combo',
      cooldown: const Duration(milliseconds: 300),
      baseLevel: 0.58,
      gain: gain,
      poolGetter: () => _comboPool,
      poolSetter: (pool) => _comboPool = pool,
      candidates: const <String>[_comboAsset],
    );
  }

  Future<void> playVictory({double gain = 1}) {
    return _playPool(
      soundId: 'victory',
      baseLevel: 0.82,
      gain: gain,
      poolGetter: () => _victoryPool,
      poolSetter: (pool) => _victoryPool = pool,
      candidates: const <String>[_victoryAsset],
    );
  }

  Future<void> playHint({double gain = 1}) {
    return _playPool(
      soundId: 'hint',
      baseLevel: 0.48,
      gain: gain,
      poolGetter: () => _hintPool,
      poolSetter: (pool) => _hintPool = pool,
      candidates: const <String>[_hintAsset],
    );
  }

  Future<void> playShuffle({double gain = 1}) {
    return _playPool(
      soundId: 'shuffle',
      baseLevel: 0.52,
      gain: gain,
      poolGetter: () => _shufflePool,
      poolSetter: (pool) => _shufflePool = pool,
      candidates: const <String>['audio/shuffle.wav'],
    );
  }

  Future<void> playCountdownTick({double gain = 1}) {
    return _playPool(
      soundId: 'countdown',
      baseLevel: 0.30,
      gain: gain,
      poolGetter: () => _countdownPool,
      poolSetter: (pool) => _countdownPool = pool,
      candidates: const <String>['audio/countdown_tick.wav'],
    );
  }

  Future<void> playResultLose({double gain = 1}) {
    return _playPool(
      soundId: 'result_lose',
      baseLevel: 0.42,
      gain: gain,
      poolGetter: () => _losePool,
      poolSetter: (pool) => _losePool = pool,
      candidates: const <String>['audio/result_lose.wav'],
    );
  }

  Future<void> playMenuTap({double gain = 1}) {
    return _playPool(
      soundId: 'menu_tap',
      cooldown: const Duration(milliseconds: 55),
      baseLevel: 0.28,
      gain: gain,
      poolGetter: () => _tileSelectPool,
      poolSetter: (pool) => _tileSelectPool = pool,
      candidates: const <String>[_menuTapAsset, _tileSelectAsset],
    );
  }

  Future<void> playMenuConfirm({double gain = 1}) {
    return _playPool(
      soundId: 'menu_confirm',
      cooldown: const Duration(milliseconds: 100),
      baseLevel: 0.40,
      gain: gain,
      poolGetter: () => _hintPool,
      poolSetter: (pool) => _hintPool = pool,
      candidates: const <String>[_menuConfirmAsset, _hintAsset],
    );
  }

  Future<void> playMenuBack({double gain = 1}) {
    return _playPool(
      soundId: 'menu_back',
      cooldown: const Duration(milliseconds: 80),
      baseLevel: 0.24,
      gain: gain,
      poolGetter: () => _tileSelectPool,
      poolSetter: (pool) => _tileSelectPool = pool,
      candidates: const <String>[_menuBackAsset, _tileSelectAsset],
    );
  }

  Future<void> playTileError({double gain = 1}) => playInvalidMove(gain: gain);

  Future<void> playResultWin({double gain = 1}) => playVictory(gain: gain);

  Future<void> startAmbience() => playBackgroundMusic();

  Future<void> stopAmbience() => stopBackgroundMusic();

  Future<void> setMusicVolume(double value) async {
    _musicVolume = value.clamp(0.0, 1.0);
    await _storage.setDouble(_musicVolumeKey, _musicVolume);
    notifyListeners();
    await _syncBackgroundMusicState();
  }

  Future<void> setSfxVolume(double value) async {
    _sfxVolume = value.clamp(0.0, 1.0);
    await _storage.setDouble(_sfxVolumeKey, _sfxVolume);
    notifyListeners();
  }

  Future<void> setMuted(bool value) async {
    _muted = value;
    await _storage.setBool(_mutedKey, _muted);
    notifyListeners();
    await _syncBackgroundMusicState();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden) {
      _musicPausedByLifecycle = _musicPlayer.playing;
      unawaited(pauseBackgroundMusic());
      return;
    }

    if (state == AppLifecycleState.resumed && _musicPausedByLifecycle) {
      _musicPausedByLifecycle = false;
      unawaited(resumeBackgroundMusic());
    }
  }

  @override
  void dispose() {
    if (_isDisposed) {
      return;
    }
    _isDisposed = true;
    WidgetsBinding.instance.removeObserver(this);
    final settings = _settings;
    final listener = _settingsListener;
    if (settings != null && listener != null) {
      settings.removeListener(listener);
    }
    unawaited(
      Future.wait<void>([
        _musicPlayer.dispose(),
        if (_tileSelectPool != null) _tileSelectPool!.dispose(),
        if (_tileMatchPool != null) _tileMatchPool!.dispose(),
        if (_tileInvalidPool != null) _tileInvalidPool!.dispose(),
        if (_comboPool != null) _comboPool!.dispose(),
        if (_victoryPool != null) _victoryPool!.dispose(),
        if (_hintPool != null) _hintPool!.dispose(),
        if (_shufflePool != null) _shufflePool!.dispose(),
        if (_countdownPool != null) _countdownPool!.dispose(),
        if (_losePool != null) _losePool!.dispose(),
      ]),
    );
    super.dispose();
  }

  Future<void> _initInternal() async {
    WidgetsBinding.instance.addObserver(this);
    _musicVolume = await _storage.getDouble(
      _musicVolumeKey,
      fallback: _defaultMusicVolume,
    );
    _sfxVolume = await _storage.getDouble(
      _sfxVolumeKey,
      fallback: _defaultSfxVolume,
    );
    _muted = await _storage.getBool(_mutedKey, fallback: false);
    await _musicPlayer.setLoopMode(LoopMode.one);
    await _musicPlayer.setVolume(_effectiveMusicVolume);
    notifyListeners();
  }

  Future<void> _syncBackgroundMusicState() async {
    await init();
    if (!_wantsBackgroundMusic ||
        _muted ||
        !musicEnabled ||
        _musicVolume <= 0) {
      await pauseBackgroundMusic();
      return;
    }

    if (!await _prepareMusic()) {
      return;
    }

    try {
      await _musicPlayer.setVolume(_effectiveMusicVolume);
      if (!_musicPlayer.playing) {
        await _musicPlayer.play();
      }
    } catch (_) {
      // Missing or invalid assets should not break gameplay.
    }
  }

  Future<bool> _prepareMusic() async {
    if (_musicPrepared) {
      return true;
    }
    if (_musicUnavailable) {
      return false;
    }
    if (!await _assetExists(_musicLoopAsset)) {
      _musicUnavailable = true;
      return false;
    }

    for (final candidate in <String>[
      _bundleKey(_musicLoopAsset),
      _musicLoopAsset,
    ]) {
      try {
        await _musicPlayer.setAsset(candidate);
        _musicPrepared = true;
        debugPrint('Loaded background music asset: $candidate');
        return true;
      } catch (_) {
        // Try the alternate asset notation before giving up.
      }
    }

    debugPrint('Failed to load background music asset: $_musicLoopAsset');
    _musicUnavailable = true;
    return false;
  }

  Future<void> _playPool({
    required String soundId,
    required ap.AudioPool? Function() poolGetter,
    required void Function(ap.AudioPool pool) poolSetter,
    required List<String> candidates,
    required double baseLevel,
    required double gain,
    Duration? cooldown,
  }) async {
    if (_muted || !sfxEnabled || _sfxVolume <= 0) {
      return;
    }
    if (!_isCooldownAvailable(soundId, cooldown)) {
      return;
    }

    try {
      await init();
      var pool = poolGetter();
      pool ??= await _resolvePool(candidates);
      if (pool == null) {
        return;
      }
      poolSetter(pool);
      await pool.start(
        volume: _scaledSfxVolume(
          baseLevel,
          gain * _randomizedMultiplier(variation: 0.05),
        ),
      );
    } catch (_) {
      // Missing or invalid assets should not break gameplay.
    }
  }

  Future<ap.AudioPool?> _resolvePool(List<String> candidates) async {
    for (final candidate in candidates) {
      if (!await _assetExists(candidate)) {
        continue;
      }

      try {
        final pool = await ap.AudioPool.create(
          source: ap.AssetSource(candidate),
          minPlayers: 1,
          maxPlayers: 4,
          audioContext: _audioContext,
        );
        debugPrint('Loaded sfx asset: $candidate');
        return pool;
      } catch (_) {
        // Keep trying the local fallback assets.
      }
    }
    return null;
  }

  Future<bool> _assetExists(String relativeAssetPath) async {
    final key = _bundleKey(relativeAssetPath);
    try {
      await rootBundle.load(key);
      return true;
    } catch (_) {
      return false;
    }
  }

  bool _isCooldownAvailable(String soundId, Duration? cooldown) {
    if (cooldown == null) {
      return true;
    }

    final now = DateTime.now();
    final lastPlayedAt = _cooldowns[soundId];
    if (lastPlayedAt != null && now.difference(lastPlayedAt) < cooldown) {
      return false;
    }
    _cooldowns[soundId] = now;
    return true;
  }

  double get _effectiveMusicVolume => _muted || !musicEnabled ? 0 : _musicVolume;

  double _scaledSfxVolume(double baseLevel, double gain) {
    return (_sfxVolume * baseLevel * gain).clamp(0.0, 1.0);
  }

  double _randomizedMultiplier({required double variation}) {
    final min = 1 - variation;
    final max = 1 + variation;
    return min + (_random.nextDouble() * (max - min));
  }

  String _bundleKey(String relativeAssetPath) => 'assets/$relativeAssetPath';
}
