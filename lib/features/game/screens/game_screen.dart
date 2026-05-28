import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../theme/app_theme.dart';
import '../../../core/widgets/arena_shell.dart';
import '../../../services/audio_service.dart';
import '../controllers/game_controller.dart';
import '../models/board_arena_family.dart';
import '../widgets/board_view.dart';
import '../widgets/hud_bar.dart';
import 'home_screen.dart';
import 'result_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  static const routeName = '/game';

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _boardTopInset = 41.0;
  static const _boardBottomInset = 48.0;

  Timer? _boardRevealTimer;
  Timer? _tileSpawnTimer;
  int _lastShownUiMessageVersion = 0;
  bool _showPreparedBoard = false;
  int _visibleTileCount = 0;

  @override
  void dispose() {
    _boardRevealTimer?.cancel();
    _tileSpawnTimer?.cancel();
    super.dispose();
  }

  void _syncBoardReveal(GameController controller) {
    if (controller.isPreparingBoard || controller.board == null) {
      _boardRevealTimer?.cancel();
      _tileSpawnTimer?.cancel();
      _visibleTileCount = 0;
      if (_showPreparedBoard) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _showPreparedBoard = false;
            });
          }
        });
      }
      return;
    }

    if (_showPreparedBoard || _boardRevealTimer != null) {
      return;
    }

    _boardRevealTimer = Timer(const Duration(milliseconds: 340), () {
      _boardRevealTimer = null;
      if (!mounted) {
        return;
      }
      setState(() {
        _showPreparedBoard = true;
        _visibleTileCount = 0;
      });
      _startTileSpawn(controller);
    });
  }

  void _startTileSpawn(GameController controller) {
    _tileSpawnTimer?.cancel();
    final targetCount = controller.board?.activeTiles.length ?? 0;
    if (targetCount <= 0) {
      return;
    }
    _tileSpawnTimer = Timer.periodic(const Duration(milliseconds: 42), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      final nextCount = (_visibleTileCount + 3).clamp(0, targetCount);
      setState(() {
        _visibleTileCount = nextCount;
      });
      if (nextCount >= targetCount) {
        timer.cancel();
        _tileSpawnTimer = null;
      }
    });
  }

  void _syncUiMessage(GameController controller) {
    final message = controller.uiMessage;
    if (message == null ||
        controller.uiMessageVersion == _lastShownUiMessageVersion) {
      return;
    }

    _lastShownUiMessageVersion = controller.uiMessageVersion;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final messenger = ScaffoldMessenger.of(context);
      messenger.hideCurrentSnackBar();
      messenger.showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(milliseconds: 1200),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaPadding = MediaQuery.paddingOf(context);
    final boardTopInset = mediaPadding.top + _boardTopInset;
    final boardBottomInset = mediaPadding.bottom + _boardBottomInset;

    return Consumer<GameController>(
      builder: (context, controller, _) {
        _syncBoardReveal(controller);
        _syncUiMessage(controller);
        final family = BoardArenaFamilyCatalog.byArenaId(
          controller.selectedBoardArena.id,
        );
        if (controller.lastSession != null &&
            !controller.isRunning &&
            !controller.isCountdown) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted &&
                ModalRoute.of(context)?.settings.name == GameScreen.routeName) {
              Navigator.pushReplacementNamed(context, ResultScreen.routeName);
            }
          });
        }

        return Scaffold(
          body: ArenaShell(
            sceneTheme: family?.sceneTheme ?? ArenaShell.defaultSceneTheme,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  top: boardTopInset,
                  bottom: boardBottomInset,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: controller.isPreparingBoard || !_showPreparedBoard
                        ? const _BoardLoadingState(key: ValueKey('loading'))
                        : BoardView(
                            key: const ValueKey('board'),
                            controller: controller,
                            visibleTileCount: _visibleTileCount,
                          ),
                  ),
                ),
                Positioned(
                  top: mediaPadding.top,
                  left: 0,
                  right: 0,
                  child: HudBar(
                    score: controller.score,
                    combo: controller.combo,
                    currentLevelLabel: controller.currentLevelLabel,
                    currentLevelHint: controller.currentLevelHint,
                    remainingSeconds: controller.remainingSeconds,
                    timerProgress: controller.timerProgress,
                    isFinalWindow: controller.isFinalWindow,
                    targetScore: controller.targetScore,
                    targetProgress: controller.targetProgress,
                    pressureLabel: controller.pressureLabel,
                    focusHint: controller.focusHint,
                    sceneTheme:
                        family?.sceneTheme ?? ArenaShell.defaultSceneTheme,
                    familyColors:
                        family?.colors ??
                        const <Color>[
                          AppTheme.accent,
                          AppTheme.gold,
                          AppTheme.highlight,
                        ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: mediaPadding.bottom - 2,
                  child: _BottomActionsBar(controller: controller),
                ),
                if (controller.isCountdown)
                  Center(
                    child: Text(
                      '${controller.countdown}',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BoardLoadingState extends StatelessWidget {
  const _BoardLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 34,
            height: 34,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          const SizedBox(height: 14),
          Text(
            'Chargement de l arene...',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomActionsBar extends StatelessWidget {
  const _BottomActionsBar({required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final audio = context.read<AudioService?>();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: const Color(0xFF1C130D).withValues(alpha: 0.9),
        border: Border.all(color: const Color(0x66F2DFB2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _BottomActionButton(
              icon: Icons.home_outlined,
              label: 'Menu',
              onTap: () async {
                await audio?.playMenuBack();
                await controller.abandonGame();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    HomeScreen.routeName,
                    (route) => false,
                  );
                }
              },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _BottomActionButton(
              icon: Icons.refresh,
              label: 'Nouvelle',
              onTap: () async {
                await audio?.playMenuConfirm();
                await controller.startNewGame();
              },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _BottomActionButton(
              icon: Icons.lightbulb_outline,
              label: 'Indice',
              onTap: () async {
                await audio?.playMenuTap(gain: 0.86);
                controller.useHint();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomActionButton extends StatelessWidget {
  const _BottomActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final FutureOr<void> Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0x22FFF8EC),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          await onTap?.call();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 5),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(icon, size: 15, color: AppTheme.textPrimary),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
