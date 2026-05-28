import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:majhong/core/audio/game_audio_controller.dart';
import 'package:majhong/features/game/controllers/game_controller.dart';
import 'package:majhong/features/game/engine/board_generator.dart';
import 'package:majhong/features/game/models/board_model.dart';
import 'package:majhong/features/game/models/game_session_model.dart';
import 'package:majhong/features/game/models/tile_model.dart';
import 'package:majhong/features/game/screens/game_screen.dart';
import 'package:majhong/features/game/screens/result_screen.dart';
import 'package:majhong/features/game/widgets/board_view.dart';
import 'package:majhong/features/leaderboard/leaderboard_manager.dart';
import 'package:majhong/features/progression/controllers/player_progress_controller.dart';
import 'package:majhong/features/settings/controllers/settings_controller.dart';
import 'package:majhong/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('game board keeps full-screen height after countdown', (
    tester,
  ) async {
    final controller =
        GameController(
            progressController: PlayerProgressController(),
            settingsController: SettingsController(),
            leaderboardManager: FakeLeaderboardManager(),
            audioController: GameAudioController(),
          )
          ..board = BoardGenerator().generate(
            rows: 0,
            columns: 0,
            nearMissIntensity: 0.5,
          )
          ..isRunning = true
          ..isCountdown = false;

    await tester.pumpWidget(
      ChangeNotifierProvider<GameController>.value(
        value: controller,
        child: const MaterialApp(home: GameScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    final boardSize = tester.getSize(find.byType(BoardView));
    final boardTopLeft = tester.getTopLeft(find.byType(BoardView));
    expect(boardSize.height, greaterThan(320));
    expect(boardTopLeft.dy, greaterThanOrEqualTo(41));
    expect(find.byType(BoardView), findsOneWidget);
  });

  testWidgets('board layout stays stable when a tile is removed', (
    tester,
  ) async {
    final leftTile = const TileModel(
      id: 'left',
      symbol: 'B1',
      row: 0,
      column: 0,
      layer: 0,
    );
    final rightTile = const TileModel(
      id: 'right',
      symbol: 'B2',
      row: 0,
      column: 8,
      layer: 0,
    );

    final controller =
        GameController(
            progressController: PlayerProgressController(),
            settingsController: SettingsController(),
            leaderboardManager: FakeLeaderboardManager(),
            audioController: GameAudioController(),
          )
          ..board = BoardModel(
            rows: 2,
            columns: 10,
            tiles: [leftTile, rightTile],
          )
          ..isRunning = true
          ..isCountdown = false;

    await tester.pumpWidget(
      ChangeNotifierProvider<GameController>.value(
        value: controller,
        child: const MaterialApp(home: GameScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    final initialRightTopLeft = tester.getTopLeft(
      find.byKey(const ValueKey('right')),
    );

    controller.board = BoardModel(
      rows: 2,
      columns: 10,
      tiles: [leftTile.copyWith(isRemoved: true), rightTile],
    );
    controller.notifyListeners();
    await tester.pumpAndSettle();

    final afterRemovalRightTopLeft = tester.getTopLeft(
      find.byKey(const ValueKey('right')),
    );

    expect(afterRemovalRightTopLeft.dx, closeTo(initialRightTopLeft.dx, 0.01));
    expect(afterRemovalRightTopLeft.dy, closeTo(initialRightTopLeft.dy, 0.01));
  });

  testWidgets('result screen stays stable on short screens without scroll', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    const session = GameSessionModel(
      modeId: 'debutant',
      boardArenaId: 'aleatoire',
      durationSeconds: 36,
      hintsUsed: 0,
      shufflesUsed: 0,
      score: 4148,
      moves: 18,
      matches: 9,
      mistakes: 0,
      bestCombo: 16,
      precision: 1,
      playerCompletion: 1,
      didWin: true,
      didClearBoard: true,
      percentile: 92,
      league: 'Or',
      earnedStars: 2,
      earnedLevelLabel: 'Standard',
      insights: <String>[],
      averageDecisionMs: 900,
      targetScore: 3000,
      targetDelta: 1148,
      missedObviousPairs: 0,
      replayMoments: <String>[],
      nextStep: 'Rejouez tout de suite.',
      summaryLabel: 'Plateau vide',
    );
    final progressController = PlayerProgressController();
    await progressController.load();
    await progressController.registerSession(session);

    final controller = GameController(
      progressController: progressController,
      settingsController: SettingsController(),
      leaderboardManager: FakeLeaderboardManager(),
      audioController: GameAudioController(),
    )..lastSession = session;

    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first.physicalSize = const Size(412, 640);
    binding.platformDispatcher.views.first.devicePixelRatio = 1.0;
    addTearDown(() {
      binding.platformDispatcher.views.first.resetPhysicalSize();
      binding.platformDispatcher.views.first.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<PlayerProgressController>.value(
            value: progressController,
          ),
          ChangeNotifierProvider<GameController>.value(value: controller),
        ],
        child: MaterialApp(
          theme: AppTheme.darkArenaTheme,
          home: const ResultScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(SingleChildScrollView), findsNothing);
    expect(tester.takeException(), isNull);
    expect(find.text('Meilleur temps'), findsOneWidget);
    expect(find.text('Meilleur score'), findsOneWidget);
    expect(find.text('36s'), findsWidgets);
    expect(find.text('4148'), findsWidgets);
    expect(find.text('Rejouer'), findsOneWidget);
    expect(find.text('Retour a l accueil'), findsOneWidget);
  });
}
