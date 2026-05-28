import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../theme/app_theme.dart';
import '../../../core/widgets/arena_shell.dart';
import '../../../services/audio_service.dart';
import '../../progression/controllers/player_progress_controller.dart';
import '../controllers/game_controller.dart';
import '../models/board_arena_family.dart';
import '../widgets/board_arena_widgets.dart';
import 'game_screen.dart';

class BoardFamilyScreen extends StatelessWidget {
  const BoardFamilyScreen({super.key});

  static const routeName = '/board-family';

  @override
  Widget build(BuildContext context) {
    final familyId =
        ModalRoute.of(context)?.settings.arguments as String? ?? '';
    final family = BoardArenaFamilyCatalog.byId(familyId);

    if (family == null) {
      return Scaffold(
        body: ArenaShell(
          child: Center(
            child: Text(
              'Famille introuvable',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
      );
    }

    final profile = context.watch<PlayerProgressController>().profile;
    final gameController = context.watch<GameController>();
    final totalStars = family.arenas.fold<int>(
      0,
      (value, arena) => value + (profile.arenaStars[arena.id] ?? 0),
    );

    return Scaffold(
      body: ArenaShell(
        sceneTheme: family.sceneTheme,
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () async {
                      await context.read<AudioService?>()?.playMenuBack();
                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      family.name,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: Colors.white.withValues(alpha: 0.055),
                      border: Border.all(
                        color: family.colors[2].withValues(alpha: 0.14),
                      ),
                    ),
                    child: Text(
                      '${family.arenas.length} arenes',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      family.colors[0].withValues(alpha: 0.6),
                      family.colors[1].withValues(alpha: 0.28),
                      family.colors[2].withValues(alpha: 0.1),
                    ],
                  ),
                  border: Border.all(
                    color: family.colors[2].withValues(alpha: 0.2),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                family.subtitle,
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                family.description,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: AppTheme.textMuted,
                                      height: 1.35,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        _ChapterStat(
                          label: 'Collection',
                          value: '$totalStars/120',
                          accent: family.colors[2],
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _MoodChip(
                          icon: Icons.auto_awesome_rounded,
                          label: family.sceneTheme.atmosphereLabel,
                        ),
                        _MoodChip(
                          icon: Icons.palette_outlined,
                          label: family.subtitle,
                          compact: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Arenes du chapitre',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  const spacing = 10.0;
                  final columnCount = constraints.maxWidth >= 900
                      ? 5
                      : constraints.maxWidth >= 620
                      ? 4
                      : constraints.maxWidth >= 390
                      ? 3
                      : 2;
                  final itemWidth =
                      (constraints.maxWidth - (spacing * (columnCount - 1))) /
                      columnCount;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final boardArena in family.arenas)
                        SizedBox(
                          width: itemWidth,
                          child: BoardArenaChoiceChip(
                            arena: boardArena,
                            stars: profile.arenaStars[boardArena.id] ?? 0,
                            selected:
                                gameController.selectedBoardArena.id ==
                                boardArena.id,
                            familyColors: family.colors,
                            sceneTheme: family.sceneTheme,
                            onTap: () async {
                              final audio = context.read<AudioService?>();
                              final controller =
                                  context.read<GameController>();
                              final navigator = Navigator.of(context);
                              await audio?.playMenuConfirm();
                              controller.selectBoardArena(boardArena);
                              unawaited(controller.startNewGame());
                              navigator.pushNamed(GameScreen.routeName);
                            },
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChapterStat extends StatelessWidget {
  const _ChapterStat({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.16),
            Colors.white.withValues(alpha: 0.04),
          ],
        ),
        border: Border.all(color: accent.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppTheme.textMuted),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: accent,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _MoodChip extends StatelessWidget {
  const _MoodChip({
    required this.icon,
    required this.label,
    this.compact = false,
  });

  final IconData icon;
  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Colors.white.withValues(alpha: 0.055),
        border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: Row(
        mainAxisSize: compact ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppTheme.gold),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
