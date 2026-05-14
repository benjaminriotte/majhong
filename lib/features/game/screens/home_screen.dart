import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../theme/app_theme.dart';
import '../../../core/widgets/arena_shell.dart';
import '../../progression/controllers/player_progress_controller.dart';
import '../../progression/screens/progression_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../controllers/game_controller.dart';
import '../engine/board_generator.dart';
import '../models/arena_config.dart';
import 'game_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<PlayerProgressController>().profile;
    final gameController = context.watch<GameController>();

    return Scaffold(
      body: ArenaShell(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x337C2F2E), Color(0x11271C17)],
                    ),
                    border: Border.all(
                      color: AppTheme.gold.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    'Mahjong',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.gold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Arena Mahjong',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        'Session courte en solitaire',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, SettingsScreen.routeName),
                  icon: const Icon(Icons.tune_rounded),
                ),
              ],
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF3A2A22),
                    Color(0xFF2A211B),
                    Color(0xFF4A3429),
                  ],
                ),
                border: Border.all(
                  color: AppTheme.gold.withValues(alpha: 0.18),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.24),
                    blurRadius: 28,
                    offset: const Offset(0, 18),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progression des etoiles',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Chaque arene commence avec 90s, 4 indices et 3 melanges.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textMuted,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _StarTierCard(
                          tier: '1',
                          level: 'Deb.',
                          accent: const Color(0xFFD08C52),
                          rules: const ['90s', '4 ind.', '3 mel.'],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StarTierCard(
                          tier: '2',
                          level: 'Std.',
                          accent: AppTheme.gold,
                          rules: const ['60s', '2 ind.', '2 mel.'],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StarTierCard(
                          tier: '3',
                          level: 'Mtr.',
                          accent: AppTheme.accent,
                          rules: const ['30s', '0 ind.', '1 mel.'],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Arena',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const spacing = 6.0;
                      final columnCount = constraints.maxWidth >= 620
                          ? 8
                          : constraints.maxWidth >= 470
                          ? 6
                          : 5;
                      final itemWidth =
                          (constraints.maxWidth -
                              (spacing * (columnCount - 1))) /
                          columnCount;

                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          for (final boardArena in BoardArenaCatalog.all)
                            SizedBox(
                              width: itemWidth,
                              child: _BoardArenaChoiceChip(
                                arena: boardArena,
                                stars: profile.arenaStars[boardArena.id] ?? 0,
                                selected:
                                    gameController.selectedBoardArena.id ==
                                    boardArena.id,
                                onTap: () async {
                                  final controller = context
                                      .read<GameController>();
                                  controller.selectBoardArena(boardArena);
                                  await controller.startNewGame();
                                  if (context.mounted) {
                                    Navigator.pushNamed(
                                      context,
                                      GameScreen.routeName,
                                    );
                                  }
                                },
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _HeroMetric(
                          label: 'Ligue',
                          value: profile.league,
                          accent: AppTheme.gold,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _HeroMetric(
                          label: 'Record',
                          value: '${profile.bestScore}',
                          accent: AppTheme.accent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _HeroMetric(
                          label: 'Serie',
                          value: '${profile.currentStreak}',
                          accent: AppTheme.highlight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: FrostCard(
                    child: _StatLine(
                      title: 'Taux de victoire',
                      value: '${(profile.winRate * 100).round()}%',
                      accent: AppTheme.accent,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: FrostCard(
                    child: _StatLine(
                      title: 'Niveau joueur',
                      value: '${profile.playerLevel}',
                      accent: AppTheme.plum,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            FrostCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Statut local',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Le classement local reste actif avec vos percentiles, vos scores cibles et votre progression joueur.',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppTheme.textMuted,
                                height: 1.4,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      ProgressionScreen.routeName,
                    ),
                    child: const Text('Progression'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  const _HeroMetric({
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x22F5EAD8), Color(0x1032251D)],
        ),
        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.14)),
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
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              maxLines: 1,
              softWrap: false,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: accent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StarTierCard extends StatelessWidget {
  const _StarTierCard({
    required this.tier,
    required this.level,
    required this.accent,
    required this.rules,
  });

  final String tier;
  final String level;
  final Color accent;
  final List<String> rules;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.15),
            Colors.white.withValues(alpha: 0.03),
          ],
        ),
        border: Border.all(color: accent.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$tier*',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    level,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          for (var i = 0; i < rules.length; i++) ...[
            Text(
              rules[i],
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w600,
                height: 1.05,
              ),
            ),
            if (i != rules.length - 1) const SizedBox(height: 3),
          ],
        ],
      ),
    );
  }
}

// ignore: unused_element
class _ArenaChoiceChip extends StatelessWidget {
  const _ArenaChoiceChip({
    required this.arena,
    required this.selected,
    required this.onTap,
  });

  final ArenaConfig arena;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: selected
              ? const Color(0x2AD8BB78)
              : Colors.white.withValues(alpha: 0.04),
          border: Border.all(
            color: selected
                ? AppTheme.gold.withValues(alpha: 0.42)
                : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              arena.name,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: selected ? AppTheme.gold : AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              arena.subtitle,
              maxLines: 3,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textMuted,
                fontSize: 10.5,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: unused_element
class _ArenaLaunchButton extends StatelessWidget {
  const _ArenaLaunchButton({required this.arena, required this.selected});

  final ArenaConfig arena;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final controller = context.read<GameController>();

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: selected
              ? const Color(0xFF8A3532)
              : AppTheme.panelStrong.withValues(alpha: 0.92),
          foregroundColor: AppTheme.textPrimary,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: selected
                  ? AppTheme.gold.withValues(alpha: 0.4)
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
        ),
        onPressed: () async {
          controller.selectArena(arena);
          await controller.startNewGame(arena: arena);
          if (context.mounted) {
            Navigator.pushNamed(context, GameScreen.routeName);
          }
        },
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    arena.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: selected ? AppTheme.gold : AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    arena.subtitle.replaceAll('\n', '  •  '),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textMuted,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              Icons.play_arrow_rounded,
              color: selected ? AppTheme.gold : AppTheme.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}

class _BoardArenaChoiceChip extends StatelessWidget {
  const _BoardArenaChoiceChip({
    required this.arena,
    required this.stars,
    required this.selected,
    required this.onTap,
  });

  final BoardArenaConfig arena;
  final int stars;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final compactName = arena.name == 'Aleatoire' ? 'Mix' : arena.name;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: selected
              ? const Color(0x228ED7A5)
              : Colors.white.withValues(alpha: 0.04),
          border: Border.all(
            color: selected
                ? AppTheme.accent.withValues(alpha: 0.42)
                : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 24,
              width: double.infinity,
              child: _ArenaPreview(
                cells: BoardGenerator.previewCellsForTemplates(
                  arena.templateIds,
                ),
                selected: selected,
              ),
            ),
            const SizedBox(height: 5),
            SizedBox(
              width: double.infinity,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  compactName,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: selected ? AppTheme.accent : AppTheme.textPrimary,
                  ),
                  maxLines: 1,
                ),
              ),
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Padding(
                  padding: EdgeInsets.only(right: index == 2 ? 0 : 3),
                  child: Icon(
                    index < stars
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    size: 10,
                    color: index < stars
                        ? AppTheme.gold
                        : Colors.white.withValues(alpha: 0.24),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArenaPreview extends StatelessWidget {
  const _ArenaPreview({required this.cells, required this.selected});

  final List<BoardPreviewCell> cells;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black.withValues(alpha: 0.12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: CustomPaint(
          painter: _ArenaPreviewPainter(cells: cells, selected: selected),
        ),
      ),
    );
  }
}

class _ArenaPreviewPainter extends CustomPainter {
  const _ArenaPreviewPainter({required this.cells, required this.selected});

  final List<BoardPreviewCell> cells;
  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    if (cells.isEmpty) {
      return;
    }

    final minColumn = cells
        .map((cell) => cell.column)
        .reduce((value, element) => value < element ? value : element);
    final maxColumn = cells
        .map((cell) => cell.column)
        .reduce((value, element) => value > element ? value : element);
    final minRow = cells
        .map((cell) => cell.row)
        .reduce((value, element) => value < element ? value : element);
    final maxRow = cells
        .map((cell) => cell.row)
        .reduce((value, element) => value > element ? value : element);

    final logicalWidth = ((maxColumn - minColumn) / 2) + 1;
    final logicalHeight = ((maxRow - minRow) / 2) + 1;
    final tileSize = [
      size.width / logicalWidth,
      size.height / logicalHeight,
    ].reduce((a, b) => a < b ? a : b);
    final drawWidth = logicalWidth * tileSize;
    final drawHeight = logicalHeight * tileSize;
    final offsetX = (size.width - drawWidth) / 2;
    final offsetY = (size.height - drawHeight) / 2;
    final orderedCells = [...cells]..sort((a, b) => a.layer.compareTo(b.layer));

    final strokePaint = Paint()
      ..color = Colors.white.withValues(alpha: selected ? 0.22 : 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    for (final cell in orderedCells) {
      final layerShift = cell.layer * (tileSize * 0.12);
      final x =
          offsetX + (((cell.column - minColumn) / 2) * tileSize) + layerShift;
      final y = offsetY + (((cell.row - minRow) / 2) * tileSize) - layerShift;
      final fillPaint = Paint()
        ..color = (selected ? AppTheme.accent : AppTheme.gold).withValues(
          alpha: cell.layer > 0
              ? (selected ? 0.96 : 0.72)
              : (selected ? 0.78 : 0.46),
        );
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, tileSize - 1.2, tileSize - 1.2),
        const Radius.circular(2.4),
      );
      canvas.drawRRect(rect, fillPaint);
      canvas.drawRRect(rect, strokePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ArenaPreviewPainter oldDelegate) {
    return oldDelegate.cells != cells || oldDelegate.selected != selected;
  }
}

class _StatLine extends StatelessWidget {
  const _StatLine({
    required this.title,
    required this.value,
    required this.accent,
  });

  final String title;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: AppTheme.textMuted),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: accent,
          ),
        ),
      ],
    );
  }
}
