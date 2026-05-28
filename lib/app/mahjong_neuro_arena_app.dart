import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/game/controllers/game_controller.dart';
import '../features/game/screens/board_family_screen.dart';
import '../features/game/screens/game_screen.dart';
import '../features/game/screens/home_screen.dart';
import '../features/game/screens/result_screen.dart';
import '../features/leaderboard/leaderboard_manager.dart';
import '../features/progression/controllers/player_progress_controller.dart';
import '../features/progression/screens/progression_screen.dart';
import '../features/settings/controllers/settings_controller.dart';
import '../features/settings/screens/settings_screen.dart';
import '../services/audio_service.dart';
import '../theme/app_theme.dart';

class MahjongNeuroArenaApp extends StatelessWidget {
  const MahjongNeuroArenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PlayerProgressController()..load(),
        ),
        ChangeNotifierProvider(create: (_) => SettingsController()..load()),
        Provider(create: (_) => FakeLeaderboardManager()),
        ChangeNotifierProxyProvider<SettingsController, AudioService>(
          create: (_) => AudioService()..init(),
          update: (_, settings, controller) =>
              controller!..bindSettings(settings),
        ),
        ChangeNotifierProxyProvider4<
          PlayerProgressController,
          SettingsController,
          FakeLeaderboardManager,
          AudioService,
          GameController
        >(
          create: (context) => GameController(
            progressController: context.read<PlayerProgressController>(),
            settingsController: context.read<SettingsController>(),
            leaderboardManager: context.read<FakeLeaderboardManager>(),
            audioController: context.read<AudioService>(),
          ),
          update:
              (context, progress, settings, leaderboard, audio, controller) =>
                  controller!..bind(
                    progressController: progress,
                    settingsController: settings,
                    leaderboardManager: leaderboard,
                    audioController: audio,
                  ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Arène Neuro Mahjong',
        theme: AppTheme.darkArenaTheme,
        initialRoute: HomeScreen.routeName,
        routes: {
          HomeScreen.routeName: (_) => const HomeScreen(),
          BoardFamilyScreen.routeName: (_) => const BoardFamilyScreen(),
          GameScreen.routeName: (_) => const GameScreen(),
          ResultScreen.routeName: (_) => const ResultScreen(),
          ProgressionScreen.routeName: (_) => const ProgressionScreen(),
          SettingsScreen.routeName: (_) => const SettingsScreen(),
        },
      ),
    );
  }
}
