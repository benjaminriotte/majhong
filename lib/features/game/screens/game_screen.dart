import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../theme/app_theme.dart';
import '../../../core/widgets/arena_shell.dart';
import '../controllers/game_controller.dart';
import '../models/board_arena_family.dart';
import '../widgets/board_view.dart';
import '../widgets/hud_bar.dart';
import 'home_screen.dart';
import 'result_screen.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  static const routeName = '/game';

  @override
  Widget build(BuildContext context) {
    return Consumer<GameController>(
      builder: (context, controller, _) {
        final family = BoardArenaFamilyCatalog.byArenaId(
          controller.selectedBoardArena.id,
        );
        if (controller.lastSession != null &&
            !controller.isRunning &&
            !controller.isCountdown) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted &&
                ModalRoute.of(context)?.settings.name == routeName) {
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
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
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
                                family?.sceneTheme ??
                                ArenaShell.defaultSceneTheme,
                            familyColors: family?.colors ?? const <Color>[
                              AppTheme.accent,
                              AppTheme.gold,
                              AppTheme.highlight,
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: BoardView(controller: controller),
                          ),
                        ),
                        const SizedBox(height: 10),
                        _BottomActionsBar(controller: controller),
                      ],
                    ),
                  ),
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

class _BottomActionsBar extends StatelessWidget {
  const _BottomActionsBar({required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              onTap: controller.startNewGame,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _BottomActionButton(
              icon: Icons.shuffle,
              label: 'Melanger',
              onTap: controller.useShuffle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _BottomActionButton(
              icon: Icons.lightbulb_outline,
              label: 'Indice',
              onTap: controller.useHint,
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
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(icon, size: 18, color: AppTheme.textPrimary),
                const SizedBox(height: 5),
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
