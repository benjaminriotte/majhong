import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../services/audio_service.dart';
import '../../leaderboard/leaderboard_manager.dart';
import '../../progression/controllers/player_progress_controller.dart';
import '../../settings/controllers/settings_controller.dart';
import '../engine/board_generator.dart';
import '../engine/combo_manager.dart';
import '../engine/difficulty_manager.dart';
import '../engine/mahjong_engine.dart';
import '../engine/score_manager.dart';
import '../engine/timer_manager.dart';
import '../models/arena_config.dart';
import '../models/board_model.dart';
import '../models/game_session_model.dart';
import '../models/tile_model.dart';

class GameController extends ChangeNotifier {
  GameController({
    required PlayerProgressController progressController,
    required SettingsController settingsController,
    required FakeLeaderboardManager leaderboardManager,
    required AudioService audioController,
  }) : _progressController = progressController,
       _settingsController = settingsController,
       _leaderboardManager = leaderboardManager,
       _audioController = audioController;

  final BoardGenerator _boardGenerator = BoardGenerator();
  final MahjongEngine _mahjongEngine = MahjongEngine();
  final ScoreManager _scoreManager = ScoreManager();
  final ComboManager _comboManager = ComboManager();
  final DifficultyManager _difficultyManager = DifficultyManager();

  PlayerProgressController _progressController;
  SettingsController _settingsController;
  FakeLeaderboardManager _leaderboardManager;
  AudioService _audioController;

  Timer? _ticker;
  TimerManager? _timerManager;
  DifficultySnapshot? _difficultySnapshot;
  DateTime? _lastMatchTime;
  DateTime? _sessionStartedAt;
  bool _didAnnounceFinalWindow = false;
  int _freePairsAtLastHint = 0;
  int _initialTileCount = 0;
  int? _lastUrgencyTickSecond;
  int _sessionDurationSeconds = ArenaCatalog.debutant.durationSeconds;
  int _removalSequence = 0;
  int _uiMessageVersion = 0;
  ArenaConfig _selectedArena = ArenaCatalog.debutant;
  BoardArenaConfig _selectedBoardArena = BoardArenaCatalog.aleatoire;

  BoardModel? board;
  String? selectedTileId;
  final List<_PendingRemoval> _pendingRemovals = <_PendingRemoval>[];
  Set<String> hintedTileIds = <String>{};
  String? lastErrorTileId;
  GameSessionModel? lastSession;
  String? _uiMessage;

  int score = 0;
  int moves = 0;
  int matches = 0;
  int mistakes = 0;
  int hintsLeft = 3;
  int shufflesLeft = 2;
  bool isRunning = false;
  bool isCountdown = false;
  bool isPreparingBoard = false;
  int countdown = 3;

  void bind({
    required PlayerProgressController progressController,
    required SettingsController settingsController,
    required FakeLeaderboardManager leaderboardManager,
    required AudioService audioController,
  }) {
    _progressController = progressController;
    _settingsController = settingsController;
    _leaderboardManager = leaderboardManager;
    _audioController = audioController;
  }

  int get combo => _comboManager.combo;
  int get bestCombo => _comboManager.bestCombo;
  ArenaConfig get selectedArena => _selectedArena;
  BoardArenaConfig get selectedBoardArena => _selectedBoardArena;
  int get sessionDuration => _sessionDurationSeconds;
  int get hintsUsed => _selectedArena.hintsLeft - hintsLeft;
  int get shufflesUsed => _selectedArena.shufflesLeft - shufflesLeft;
  bool get hapticsEnabled => _settingsController.hapticsEnabled;
  bool get soundEffectsEnabled => _settingsController.soundEffectsEnabled;
  bool get ambientAudioEnabled => _settingsController.ambientAudioEnabled;
  bool get removalAnimationsEnabled =>
      _settingsController.removalAnimationsEnabled;
  bool get skipCountdownEnabled => _settingsController.skipCountdownEnabled;
  int get removalAnimationMs => removalAnimationsEnabled ? 700 : 0;
  Set<String> get removingTileIds =>
      _pendingRemovals.expand((pair) => pair.tileIds).toSet();
  List<List<String>> get removingPairs => _pendingRemovals
      .map((pair) => List<String>.from(pair.tileIds))
      .toList(growable: false);
  int get remainingSeconds =>
      _timerManager?.remainingSeconds ?? sessionDuration;
  bool get isFinalWindow => _timerManager?.isFinalWindow ?? false;
  double get timerProgress => _timerManager?.progress ?? 1;
  String? get uiMessage => _uiMessage;
  int get uiMessageVersion => _uiMessageVersion;

  double get playerCompletion {
    final totalTiles = _initialTileCount == 0
        ? (board?.tiles.length ?? 1)
        : _initialTileCount;
    final activeTiles = board?.activeTiles.length ?? totalTiles;
    return 1 - (activeTiles / totalTiles);
  }

  int get freePairsCount => board == null
      ? 0
      : _mahjongEngine.availablePairs(_playableBoard(board!)).length;

  int get targetScore => _scoreManager.targetScoreForSession(
    durationSeconds: sessionDuration,
    difficulty: _arenaDifficulty,
  );

  int get scoreGapToTarget => score - targetScore;

  double get targetProgress =>
      targetScore == 0 ? 0 : (score / targetScore).clamp(0.0, 1.15);

  bool get isNearMissRun =>
      remainingSeconds <= 18 &&
      playerCompletion < 0.98 &&
      scoreGapToTarget >= -120;

  String get pressureLabel {
    if (isCountdown) {
      return 'Lisez le plateau. La premiere chaine compte.';
    }
    if (isFinalWindow && scoreGapToTarget < 0) {
      return 'Sprint final. Une chaine propre peut encore sauver la manche.';
    }
    if (isFinalWindow) {
      return 'Tenez bon. Chaque paire libre compte maintenant.';
    }
    if (freePairsCount <= 2) {
      return 'Plateau serre. Preserve les ouvertures sur les bords.';
    }
    if (combo >= 4) {
      return 'Vous etes lance. Gardez le rythme sans vous enfermer.';
    }
    return 'Construisez le tempo. Ouvrez d abord la zone la plus large.';
  }

  String get focusHint {
    if (hintedTileIds.isNotEmpty) {
      return 'Indice revele. Exploitez-le vite.';
    }
    if (mistakes >= 3) {
      return 'La vitesse est la. Le vrai sujet, c est la precision.';
    }
    if (scoreGapToTarget >= 0) {
      return 'Vous etes au-dessus du rythme cible.';
    }
    return 'Il manque ${scoreGapToTarget.abs()} points pour suivre la cible.';
  }

  String get currentLevelLabel => _levelForRun(
    elapsedSeconds: sessionDuration - remainingSeconds,
    hintsUsed: hintsUsed,
    shufflesUsed: shufflesUsed,
  ).label;

  String get currentLevelHint {
    final level = _levelForRun(
      elapsedSeconds: sessionDuration - remainingSeconds,
      hintsUsed: hintsUsed,
      shufflesUsed: shufflesUsed,
    );
    final masterSeconds = _masterLevelSeconds;
    final standardSeconds = _standardLevelSeconds;
    final beginnerSeconds = _beginnerLevelSeconds;
    switch (level.stars) {
      case 3:
        return 'Objectif maitre: ${_formatDuration(masterSeconds)} max, sans indice et avec 1 melange max.';
      case 2:
        return 'Objectif standard: ${_formatDuration(standardSeconds)} max, 2 indices max, 2 melanges max.';
      default:
        return 'Objectif debutant: ${_formatDuration(beginnerSeconds)} max, 4 indices max, 3 melanges max.';
    }
  }

  String get finalBannerText {
    if (!isFinalWindow) {
      return '';
    }
    if (playerCompletion >= 0.86) {
      return 'Le plateau est presque vide. Finissez proprement.';
    }
    if (scoreGapToTarget >= 0) {
      return 'Vous tenez le rythme. Gardez les sorties laterales ouvertes.';
    }
    return 'Encore une poussee. Priorite aux paires libres qui ouvrent le centre.';
  }

  double get _arenaDifficulty =>
      (_difficultySnapshot?.baseDifficulty ?? 1) *
      _selectedArena.difficultyMultiplier;

  double get _arenaNearMissIntensity =>
      ((_difficultySnapshot?.nearMissIntensity ?? 0.5) +
              _selectedArena.nearMissBias)
          .clamp(0.3, 0.8);

  void selectArena(ArenaConfig arena) {
    if (_selectedArena.id == arena.id) {
      return;
    }
    _selectedArena = arena;
    _sessionDurationSeconds = arena.durationSeconds;
    notifyListeners();
  }

  void selectBoardArena(BoardArenaConfig arena) {
    if (_selectedBoardArena.id == arena.id) {
      return;
    }
    _selectedBoardArena = arena;
    notifyListeners();
  }

  bool isTileFreeById(String tileId) {
    if (board == null) {
      return false;
    }
    if (removingTileIds.contains(tileId)) {
      return false;
    }
    final playableBoard = _playableBoard(board!);
    final tile = _mahjongEngine.findById(board!, tileId);
    if (tile == null) {
      return false;
    }

    final selectedId = selectedTileId;
    if (selectedId != null && selectedId != tileId) {
      final selectedTile = _mahjongEngine.findById(board!, selectedId);
      if (selectedTile != null &&
          _canReleaseSelectedAdjacentPair(selectedTile, tile, playableBoard)) {
        return true;
      }
    }

    return _mahjongEngine.isFree(tile, playableBoard);
  }

  Future<void> startNewGame({ArenaConfig? arena}) async {
    await _audioController.stopBackgroundMusic();
    if (arena != null) {
      _selectedArena = arena;
    }
    _ticker?.cancel();
    _comboManager.combo = 0;
    _comboManager.bestCombo = 0;
    selectedTileId = null;
    _pendingRemovals.clear();
    hintedTileIds = <String>{};
    lastErrorTileId = null;
    score = 0;
    moves = 0;
    matches = 0;
    mistakes = 0;
    hintsLeft = _selectedArena.hintsLeft;
    shufflesLeft = _selectedArena.shufflesLeft;
    lastSession = null;
    _didAnnounceFinalWindow = false;
    _freePairsAtLastHint = 0;
    _lastUrgencyTickSecond = null;
    board = null;
    isRunning = false;
    isCountdown = false;
    isPreparingBoard = true;

    notifyListeners();

    _difficultySnapshot = _difficultyManager.calibrate(
      _progressController.profile,
    );
    try {
      final generatedBoard =
          await compute(_generateBoardOnWorker, <String, Object>{
            'nearMissIntensity': _arenaNearMissIntensity,
            'templateIds': _selectedBoardArena.templateIds,
          });
      board = _boardFromMap(generatedBoard);
    } catch (_) {
      board = _boardGenerator.generate(
        rows: 0,
        columns: 0,
        nearMissIntensity: _arenaNearMissIntensity,
        templateIds: _selectedBoardArena.templateIds,
      );
    }
    _initialTileCount = board?.tiles.length ?? 0;
    _sessionDurationSeconds = _durationForArena(_selectedArena);
    _timerManager = TimerManager(totalSeconds: sessionDuration);
    _sessionStartedAt = DateTime.now();
    isRunning = skipCountdownEnabled;
    isCountdown = !skipCountdownEnabled;
    isPreparingBoard = false;
    countdown = skipCountdownEnabled ? 0 : 3;
    notifyListeners();
    unawaited(_audioController.playBackgroundMusic());
    if (isCountdown) {
      unawaited(_audioController.playCountdownTick());
    }

    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (isCountdown) {
        countdown--;
        if (countdown <= 0) {
          isCountdown = false;
          isRunning = true;
        } else {
          unawaited(_audioController.playCountdownTick());
        }
        notifyListeners();
        return;
      }

      if (!isRunning || _timerManager == null) {
        return;
      }

      if (_lastMatchTime != null &&
          DateTime.now().difference(_lastMatchTime!).inMilliseconds > 4000) {
        _comboManager.decay();
      }

      final isDone = _timerManager!.tick();
      _runInGameAudioPulse();
      notifyListeners();
      if (isDone) {
        await finishGame();
      }
    });
  }

  Future<void> onTileTapped(String tileId) async {
    if (!isRunning || board == null || removingTileIds.contains(tileId)) {
      return;
    }

    final playableBoard = _playableBoard(board!);
    final tile = _mahjongEngine.findById(board!, tileId);
    if (tile == null) {
      return;
    }

    final selectedId = selectedTileId;
    final selected = selectedId == null
        ? null
        : _mahjongEngine.findById(board!, selectedId);
    final isFreeTile =
        _mahjongEngine.isFree(tile, playableBoard) ||
        (selected != null &&
            selected.id != tile.id &&
            _canReleaseSelectedAdjacentPair(selected, tile, playableBoard));
    if (!isFreeTile) {
      lastErrorTileId = tileId;
      _runHaptic(HapticFeedback.lightImpact);
      unawaited(_audioController.playInvalidMove(gain: 0.92));
      notifyListeners();
      return;
    }

    if (selectedTileId == null) {
      selectedTileId = tileId;
      _runHaptic(HapticFeedback.selectionClick);
      unawaited(_audioController.playTileSelect(gain: 0.88));
      notifyListeners();
      return;
    }

    if (selectedTileId == tileId) {
      selectedTileId = null;
      unawaited(_audioController.playTileSelect(gain: 0.58));
      notifyListeners();
      return;
    }

    final confirmedSelectedId = selectedTileId!;
    if (removingTileIds.contains(confirmedSelectedId)) {
      selectedTileId = null;
      notifyListeners();
      return;
    }
    final confirmedSelected = _mahjongEngine.findById(
      board!,
      confirmedSelectedId,
    );
    if (confirmedSelected == null) {
      selectedTileId = null;
      notifyListeners();
      return;
    }

    moves++;
    if (_mahjongEngine.canMatch(
      confirmedSelected,
      tile,
      playableBoard,
      allowSideReleaseBetweenPair: true,
    )) {
      final removal = _PendingRemoval(
        id: _removalSequence++,
        tileIds: <String>[confirmedSelected.id, tile.id],
      );
      _pendingRemovals.add(removal);
      _comboManager.registerMatch();
      matches++;
      score += _scoreManager.scoreForMatch(
        combo: combo,
        finalWindow: isFinalWindow,
      );
      _lastMatchTime = DateTime.now();
      selectedTileId = null;
      lastErrorTileId = null;
      hintedTileIds = <String>{};
      _runHaptic(HapticFeedback.mediumImpact);
      unawaited(_audioController.playTileMatch(gain: combo >= 4 ? 1.08 : 0.96));
      if (combo >= 3) {
        unawaited(_playComboAccent());
      }
      notifyListeners();

      unawaited(_completeRemoval(removal, confirmedSelected, tile));
      return;
    }

    mistakes++;
    score = math.max(0, score - _scoreManager.penaltyForMistake());
    _comboManager.registerMiss();
    lastErrorTileId = tileId;
    selectedTileId = tileId;
    _runHaptic(HapticFeedback.heavyImpact);
    unawaited(_audioController.playInvalidMove(gain: 1.0));
    notifyListeners();
  }

  void useHint() {
    if (!isRunning || board == null || hintsLeft <= 0) {
      return;
    }
    final pairs = _mahjongEngine.availablePairs(_playableBoard(board!));
    if (pairs.isEmpty) {
      return;
    }
    hintsLeft--;
    _freePairsAtLastHint = pairs.length;
    hintedTileIds = {pairs.first[0].id, pairs.first[1].id};
    unawaited(_audioController.playHint(gain: 0.92));
    notifyListeners();
  }

  bool _canReleaseSelectedAdjacentPair(
    TileModel selected,
    TileModel candidate,
    BoardModel board,
  ) {
    if (!_mahjongEngine.matchesSymbols(selected, candidate)) {
      return false;
    }
    if (selected.layer != candidate.layer) {
      return false;
    }
    final overlapsRows =
        selected.row < candidate.row + 2 && candidate.row < selected.row + 2;
    if (!overlapsRows) {
      return false;
    }
    final isAdjacentOnLeft =
        selected.column < candidate.column &&
        selected.column + 2 >= candidate.column;
    final isAdjacentOnRight =
        selected.column > candidate.column &&
        selected.column <= candidate.column + 2;
    if (!isAdjacentOnLeft && !isAdjacentOnRight) {
      return false;
    }
    return _mahjongEngine.isFree(
      candidate,
      board,
      ignoringLateralBlocker: selected,
    );
  }

  void useShuffle({bool autoTriggered = false}) {
    if (!autoTriggered && (!isRunning || board == null || shufflesLeft <= 0)) {
      return;
    }
    if (board == null || _pendingRemovals.isNotEmpty) {
      return;
    }
    if (shufflesLeft > 0) {
      shufflesLeft--;
    }
    selectedTileId = null;
    hintedTileIds = <String>{};
    board = _boardGenerator.shuffle(board!);
    _runHaptic(HapticFeedback.selectionClick);
    unawaited(_audioController.playShuffle());
    notifyListeners();
  }

  Future<void> _completeRemoval(
    _PendingRemoval removal,
    TileModel selected,
    TileModel tile,
  ) async {
    if (removalAnimationMs > 0) {
      await Future<void>.delayed(Duration(milliseconds: removalAnimationMs));
    }
    if (board == null) {
      _pendingRemovals.removeWhere((entry) => entry.id == removal.id);
      return;
    }

    final currentIds = removingTileIds;
    if (!currentIds.contains(selected.id) || !currentIds.contains(tile.id)) {
      _pendingRemovals.removeWhere((entry) => entry.id == removal.id);
      return;
    }

    board = _mahjongEngine.removePair(board!, selected, tile);
    _pendingRemovals.removeWhere((entry) => entry.id == removal.id);
    unawaited(_playRemovalPresenceAccent());
    notifyListeners();

    if (board!.isCleared) {
      await finishGame(clearedBoard: true);
      return;
    }

    if (_mahjongEngine.availablePairs(_playableBoard(board!)).isEmpty) {
      if (shufflesLeft > 0) {
        _pushUiMessage('Plus aucun coup possible. Melange automatique.');
        await Future<void>.delayed(const Duration(milliseconds: 1100));
        useShuffle(autoTriggered: true);
      } else if (_pendingRemovals.isEmpty) {
        _pushUiMessage('Plus aucun coup possible. La partie est terminee.');
        await Future<void>.delayed(const Duration(milliseconds: 1400));
        await finishGame();
      }
    }
  }

  void _pushUiMessage(String message) {
    _uiMessage = message;
    _uiMessageVersion++;
    notifyListeners();
  }

  BoardModel _playableBoard(BoardModel board) {
    if (_pendingRemovals.isEmpty) {
      return board;
    }

    final removingIds = removingTileIds;
    final playableTiles = board.tiles
        .map(
          (tile) => removingIds.contains(tile.id)
              ? tile.copyWith(isRemoved: true)
              : tile,
        )
        .toList(growable: false);
    return board.copyWith(tiles: playableTiles);
  }

  void _runHaptic(Future<void> Function() feedback) {
    if (!hapticsEnabled) {
      return;
    }
    unawaited(feedback());
  }

  void _runInGameAudioPulse() {
    if (!soundEffectsEnabled || isCountdown || !isRunning) {
      return;
    }

    if (isFinalWindow && !_didAnnounceFinalWindow) {
      _didAnnounceFinalWindow = true;
      unawaited(_audioController.playHint(gain: 0.62));
      return;
    }

    if (!isFinalWindow) {
      return;
    }

    final seconds = remainingSeconds;
    final isUrgencyBeat =
        seconds == 10 ||
        seconds == 5 ||
        seconds == 4 ||
        seconds == 3 ||
        seconds == 2 ||
        seconds == 1;
    if (!isUrgencyBeat || _lastUrgencyTickSecond == seconds) {
      return;
    }

    _lastUrgencyTickSecond = seconds;
    unawaited(
      _audioController.playCountdownTick(gain: seconds <= 3 ? 0.68 : 0.42),
    );
  }

  Future<void> _playRemovalPresenceAccent() async {
    if (!soundEffectsEnabled) {
      return;
    }
    await _audioController.playTileSelect(gain: combo >= 4 ? 0.54 : 0.42);
  }

  Future<void> _playComboAccent() async {
    await Future<void>.delayed(const Duration(milliseconds: 85));
    await _audioController.playCombo(gain: combo >= 5 ? 1.0 : 0.84);
  }

  Future<void> finishGame({bool clearedBoard = false}) async {
    if (!isRunning && !clearedBoard) {
      return;
    }
    isRunning = false;
    isCountdown = false;
    _ticker?.cancel();
    _ticker = null;
    await _audioController.stopBackgroundMusic();

    final leaderboard = _leaderboardManager.evaluate(
      score: score,
      precision: precision,
      gamesPlayed: _progressController.profile.gamesPlayed,
    );
    final elapsedSeconds = sessionDuration - remainingSeconds;
    final targetDelta = score - targetScore;
    final earnedLevel = clearedBoard
        ? _levelForRun(
            elapsedSeconds: elapsedSeconds,
            hintsUsed: hintsUsed,
            shufflesUsed: shufflesUsed,
          )
        : const _ArenaLevel(stars: 0, label: 'Aucune etoile');
    final didWin =
        clearedBoard ||
        targetDelta >= 0 ||
        playerCompletion >= 0.9 ||
        earnedLevel.stars > 0;
    final session = GameSessionModel(
      modeId: _selectedArena.id,
      boardArenaId: _selectedBoardArena.id,
      durationSeconds: elapsedSeconds,
      hintsUsed: hintsUsed,
      shufflesUsed: shufflesUsed,
      score: score,
      moves: moves,
      matches: matches,
      mistakes: mistakes,
      bestCombo: bestCombo,
      precision: precision,
      playerCompletion: playerCompletion,
      didWin: didWin,
      didClearBoard: clearedBoard,
      percentile: leaderboard.percentile,
      league: leaderboard.league,
      earnedStars: earnedLevel.stars,
      earnedLevelLabel: earnedLevel.label,
      insights: _buildInsights(
        clearedBoard: clearedBoard,
        percentile: leaderboard.percentile,
      ),
      averageDecisionMs: _averageDecisionMs(),
      targetScore: targetScore,
      targetDelta: targetDelta,
      missedObviousPairs: _estimateMissedObviousPairs(),
      replayMoments: _buildReplayMoments(
        targetDelta: targetDelta,
        clearedBoard: clearedBoard,
      ),
      nextStep: _buildNextStep(targetDelta: targetDelta),
      summaryLabel: _buildSummaryLabel(
        targetDelta: targetDelta,
        clearedBoard: clearedBoard,
      ),
    );
    lastSession = session;
    await _progressController.registerSession(session);
    if (didWin) {
      unawaited(_audioController.playVictory());
    } else {
      unawaited(_audioController.playResultLose());
    }
    notifyListeners();
  }

  Future<void> abandonGame() async {
    _ticker?.cancel();
    _ticker = null;
    isRunning = false;
    isCountdown = false;
    isPreparingBoard = false;
    countdown = 3;
    selectedTileId = null;
    _pendingRemovals.clear();
    hintedTileIds = <String>{};
    lastErrorTileId = null;
    lastSession = null;
    board = null;
    await _audioController.stopBackgroundMusic();
    notifyListeners();
  }

  List<String> _buildInsights({
    required bool clearedBoard,
    required int percentile,
  }) {
    final missedObviousPairs = _estimateMissedObviousPairs();
    final list = <String>[];

    if (bestCombo >= 6) {
      list.add(
        'Votre meilleur temps fort a ete le combo x$bestCombo. C est un rythme gagnant.',
      );
    } else {
      list.add(
        'L ouverture etait stable, mais les enchainements n ont jamais vraiment accelere.',
      );
    }

    if (missedObviousPairs > 0) {
      list.add(
        'Environ $missedObviousPairs paires evidentes ont ete laissees de cote. C est du temps recuperable.',
      );
    } else {
      list.add(
        'Le plateau est reste lisible. La precision n etait pas le principal probleme.',
      );
    }

    if (!clearedBoard && isNearMissRun) {
      list.add(
        'La fin etait serree. Une seule sequence plus propre aurait change le resultat.',
      );
    } else if (!clearedBoard) {
      list.add(
        'La seconde moitie a coute cher. Le rythme est tombe avant la fermeture du centre.',
      );
    }

    list.add('Vous depassez $percentile% des scores locaux dans cette ligue.');

    if (scoreGapToTarget < 0) {
      list.add(
        'Il manquait ${scoreGapToTarget.abs()} points pour suivre la cible. Prioriser les bords reste la correction la plus rentable.',
      );
    } else {
      list.add(
        'La cible est depassee de $scoreGapToTarget points. La prochaine marge se gagne sur une fin plus propre.',
      );
    }

    return list.take(4).toList(growable: false);
  }

  List<String> _buildReplayMoments({
    required int targetDelta,
    required bool clearedBoard,
  }) {
    final opening = matches >= 4
        ? 'Lecture d ouverture rapide. Le plateau a ete compris tot.'
        : 'Lecture d ouverture prudente. Le premier elan est venu trop tard.';
    final midgame = mistakes >= 3
        ? 'Le milieu de partie a baisse apres plusieurs selections de faible valeur.'
        : 'Le milieu de partie est reste propre, mais le plafond de combo est reste bas.';
    final endgame = clearedBoard
        ? 'La fin de partie a ete clinique. Le plateau n a jamais repris l avantage.'
        : isNearMissRun
        ? 'La fin s est jouee a peu. La derniere voie utile est restee ouverte trop tard.'
        : 'La fin de partie a perdu son rythme. Le centre est reste trop charge.';
    final targetBeat = targetDelta >= 0
        ? 'La ligne cible a ete atteinte. La prochaine marche est la regularite.'
        : 'La ligne cible est restee proche. Une chaine de plus change toute la manche.';
    return [opening, midgame, endgame, targetBeat];
  }

  String _buildNextStep({required int targetDelta}) {
    if (playerCompletion >= 0.95) {
      return 'Relancez avec le meme tempo et visez une fermeture complete.';
    }
    if (targetDelta >= -120) {
      return 'Rejouez tout de suite. Une seule poussee propre manque.';
    }
    return 'Rejouez avec une lecture plus stricte des bords avant de toucher le centre.';
  }

  String _buildSummaryLabel({
    required int targetDelta,
    required bool clearedBoard,
  }) {
    if (clearedBoard) {
      return 'Plateau vide';
    }
    if (playerCompletion >= 0.9) {
      return 'Fin solide';
    }
    if (targetDelta >= -90) {
      return 'Presque au rythme';
    }
    return 'Marge de progression';
  }

  int _estimateMissedObviousPairs() {
    final baseline = mistakes + (hintsLeft < 3 ? 1 : 0);
    final pairPressure = _freePairsAtLastHint >= 4 ? 2 : 1;
    return math.max(0, baseline + pairPressure - (precision > 0.82 ? 1 : 0));
  }

  int _averageDecisionMs() {
    if (_sessionStartedAt == null || matches == 0) {
      return 0;
    }
    return DateTime.now().difference(_sessionStartedAt!).inMilliseconds ~/
        matches;
  }

  double get precision => moves == 0 ? 1 : matches / moves;

  _ArenaLevel _levelForRun({
    required int elapsedSeconds,
    required int hintsUsed,
    required int shufflesUsed,
  }) {
    if (elapsedSeconds <= _masterLevelSeconds &&
        hintsUsed <= 0 &&
        shufflesUsed <= 1) {
      return const _ArenaLevel(stars: 3, label: 'Maitre');
    }
    if (elapsedSeconds <= _standardLevelSeconds &&
        hintsUsed <= 2 &&
        shufflesUsed <= 2) {
      return const _ArenaLevel(stars: 2, label: 'Standard');
    }
    if (elapsedSeconds <= _beginnerLevelSeconds &&
        hintsUsed <= 4 &&
        shufflesUsed <= 3) {
      return const _ArenaLevel(stars: 1, label: 'Debutant');
    }
    return const _ArenaLevel(stars: 0, label: 'Aucune etoile');
  }

  int get _masterLevelSeconds => math.max(1, (_initialTileCount * 0.9).ceil());

  int get _standardLevelSeconds =>
      math.max(_masterLevelSeconds, (_initialTileCount * 1.5).ceil());

  int get _beginnerLevelSeconds =>
      math.max(_standardLevelSeconds, _initialTileCount * 3);

  int _durationForArena(ArenaConfig arena) {
    if (arena.id == ArenaCatalog.maitre.id) {
      return _masterLevelSeconds;
    }
    if (arena.id == ArenaCatalog.standard.id) {
      return _standardLevelSeconds;
    }
    return _beginnerLevelSeconds;
  }

  String _formatDuration(int seconds) {
    if (seconds < 60) {
      return '${seconds}s';
    }
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return remainingSeconds == 0
        ? '${minutes}m'
        : '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}

Map<String, Object> _generateBoardOnWorker(Map<String, Object> params) {
  final nearMissIntensity = params['nearMissIntensity'] as double;
  final templateIds = (params['templateIds'] as List<Object>)
      .cast<String>()
      .toList(growable: false);
  final board = BoardGenerator().generate(
    rows: 0,
    columns: 0,
    nearMissIntensity: nearMissIntensity,
    templateIds: templateIds,
  );

  return <String, Object>{
    'rows': board.rows,
    'columns': board.columns,
    'tiles': board.tiles
        .map(
          (tile) => <String, Object>{
            'id': tile.id,
            'symbol': tile.symbol,
            'row': tile.row,
            'column': tile.column,
            'layer': tile.layer,
            'isRemoved': tile.isRemoved,
          },
        )
        .toList(growable: false),
  };
}

BoardModel _boardFromMap(Map<String, Object> data) {
  final tileMaps = (data['tiles'] as List<Object>)
      .cast<Map<Object?, Object?>>();
  return BoardModel(
    rows: data['rows'] as int,
    columns: data['columns'] as int,
    tiles: tileMaps
        .map(
          (tile) => TileModel(
            id: tile['id'] as String,
            symbol: tile['symbol'] as String,
            row: tile['row'] as int,
            column: tile['column'] as int,
            layer: tile['layer'] as int,
            isRemoved: tile['isRemoved'] as bool,
          ),
        )
        .toList(growable: false),
  );
}

class _PendingRemoval {
  const _PendingRemoval({required this.id, required this.tileIds});

  final int id;
  final List<String> tileIds;
}

class _ArenaLevel {
  const _ArenaLevel({required this.stars, required this.label});

  final int stars;
  final String label;
}
