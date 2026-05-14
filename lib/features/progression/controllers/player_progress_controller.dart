import 'package:flutter/foundation.dart';
import 'dart:convert';

import '../../../core/services/local_storage_service.dart';
import '../../game/models/game_session_model.dart';
import '../models/player_profile.dart';

class PlayerProgressController extends ChangeNotifier {
  PlayerProgressController({LocalStorageService? storage})
    : _storage = storage ?? LocalStorageService();

  final LocalStorageService _storage;

  static const _bestScoreKey = 'bestScore';
  static const _gamesPlayedKey = 'gamesPlayed';
  static const _gamesWonKey = 'gamesWon';
  static const _bestStreakKey = 'bestStreak';
  static const _currentStreakKey = 'currentStreak';
  static const _playerLevelKey = 'playerLevel';
  static const _leagueKey = 'league';
  static const _averageScoreKey = 'averageScore';
  static const _averageTimeKey = 'averageTime';
  static const _averagePrecisionKey = 'averagePrecision';
  static const _arenaStarsKey = 'arenaStars';
  static const _arenaBestTimesKey = 'arenaBestTimes';
  static const _arenaBestScoresKey = 'arenaBestScores';

  PlayerProfile _profile = PlayerProfile.initial();
  bool _isLoaded = false;

  PlayerProfile get profile => _profile;
  bool get isLoaded => _isLoaded;

  Future<void> load() async {
    _profile = PlayerProfile(
      bestScore: await _storage.getInt(_bestScoreKey),
      gamesPlayed: await _storage.getInt(_gamesPlayedKey),
      gamesWon: await _storage.getInt(_gamesWonKey),
      bestStreak: await _storage.getInt(_bestStreakKey),
      currentStreak: await _storage.getInt(_currentStreakKey),
      playerLevel: await _storage.getInt(_playerLevelKey, fallback: 1),
      league: _normalizeLeague(
        await _storage.getString(_leagueKey, fallback: 'Bronze'),
      ),
      averageScore: await _storage.getDouble(_averageScoreKey),
      averageTime: await _storage.getDouble(_averageTimeKey),
      averagePrecision: await _storage.getDouble(_averagePrecisionKey),
      arenaStars: _decodeArenaStars(
        await _storage.getString(_arenaStarsKey, fallback: '{}'),
      ),
      arenaBestTimes: _decodeArenaStars(
        await _storage.getString(_arenaBestTimesKey, fallback: '{}'),
      ),
      arenaBestScores: _decodeArenaStars(
        await _storage.getString(_arenaBestScoresKey, fallback: '{}'),
      ),
    );
    _isLoaded = true;
    notifyListeners();
  }

  Map<String, int> _decodeArenaStars(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return <String, int>{};
      }
      return decoded.map(
        (key, value) =>
            MapEntry(key, value is int ? value : (value as num).toInt()),
      );
    } catch (_) {
      return <String, int>{};
    }
  }

  String _normalizeLeague(String league) {
    switch (league) {
      case 'Master':
        return 'Maître';
      case 'Diamond':
        return 'Diamant';
      case 'Gold':
        return 'Or';
      case 'Silver':
        return 'Argent';
      default:
        return league;
    }
  }

  Future<void> registerSession(GameSessionModel session) async {
    final gamesPlayed = _profile.gamesPlayed + 1;
    final didWin = session.didWin || session.didClearBoard;
    final gamesWon = _profile.gamesWon + (didWin ? 1 : 0);
    final currentStreak = didWin ? _profile.currentStreak + 1 : 0;
    final bestStreak = currentStreak > _profile.bestStreak
        ? currentStreak
        : _profile.bestStreak;
    final averageScore =
        ((_profile.averageScore * _profile.gamesPlayed) + session.score) /
        gamesPlayed;
    final averageTime =
        ((_profile.averageTime * _profile.gamesPlayed) +
            session.durationSeconds) /
        gamesPlayed;
    final averagePrecision =
        ((_profile.averagePrecision * _profile.gamesPlayed) +
            session.precision) /
        gamesPlayed;
    final bestScore = session.score > _profile.bestScore
        ? session.score
        : _profile.bestScore;
    final arenaBestTimes = Map<String, int>.from(_profile.arenaBestTimes);
    final arenaBestScores = Map<String, int>.from(_profile.arenaBestScores);
    final playerLevel =
        1 + (gamesPlayed / 4).floor() + (bestScore / 2200).floor();
    final arenaStars = Map<String, int>.from(_profile.arenaStars);
    final previousBestScore = arenaBestScores[session.boardArenaId];
    if (previousBestScore == null || session.score > previousBestScore) {
      arenaBestScores[session.boardArenaId] = session.score;
    }
    if (didWin) {
      final earnedStars = session.earnedStars;
      final previousStars = arenaStars[session.boardArenaId] ?? 0;
      if (earnedStars > previousStars) {
        arenaStars[session.boardArenaId] = earnedStars;
      }
      final previousBestTime = arenaBestTimes[session.boardArenaId];
      if (previousBestTime == null ||
          session.durationSeconds < previousBestTime) {
        arenaBestTimes[session.boardArenaId] = session.durationSeconds;
      }
    }

    _profile = _profile.copyWith(
      bestScore: bestScore,
      gamesPlayed: gamesPlayed,
      gamesWon: gamesWon,
      currentStreak: currentStreak,
      bestStreak: bestStreak,
      playerLevel: playerLevel,
      league: session.league,
      averageScore: averageScore,
      averageTime: averageTime,
      averagePrecision: averagePrecision,
      arenaStars: arenaStars,
      arenaBestTimes: arenaBestTimes,
      arenaBestScores: arenaBestScores,
    );

    await _storage.setInt(_bestScoreKey, _profile.bestScore);
    await _storage.setInt(_gamesPlayedKey, _profile.gamesPlayed);
    await _storage.setInt(_gamesWonKey, _profile.gamesWon);
    await _storage.setInt(_bestStreakKey, _profile.bestStreak);
    await _storage.setInt(_currentStreakKey, _profile.currentStreak);
    await _storage.setInt(_playerLevelKey, _profile.playerLevel);
    await _storage.setString(_leagueKey, _profile.league);
    await _storage.setDouble(_averageScoreKey, _profile.averageScore);
    await _storage.setDouble(_averageTimeKey, _profile.averageTime);
    await _storage.setDouble(_averagePrecisionKey, _profile.averagePrecision);
    await _storage.setString(_arenaStarsKey, jsonEncode(_profile.arenaStars));
    await _storage.setString(
      _arenaBestTimesKey,
      jsonEncode(_profile.arenaBestTimes),
    );
    await _storage.setString(
      _arenaBestScoresKey,
      jsonEncode(_profile.arenaBestScores),
    );

    notifyListeners();
  }
}
