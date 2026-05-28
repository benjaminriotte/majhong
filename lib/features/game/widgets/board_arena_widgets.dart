import 'package:flutter/material.dart';

import '../../../core/models/arena_scene_theme.dart';
import '../../../../theme/app_theme.dart';
import '../engine/board_generator.dart';
import '../models/arena_config.dart';

class BoardArenaChoiceChip extends StatelessWidget {
  const BoardArenaChoiceChip({
    super.key,
    required this.arena,
    required this.stars,
    required this.selected,
    required this.familyColors,
    required this.sceneTheme,
    required this.onTap,
  });

  final BoardArenaConfig arena;
  final int stars;
  final bool selected;
  final List<Color> familyColors;
  final ArenaSceneTheme sceneTheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final compactName = arena.name == 'Aleatoire' ? 'Mix' : arena.name;
    final visualTheme = _ArenaCardTheme.resolve(
      arena: arena,
      familyColors: familyColors,
      sceneTheme: sceneTheme,
    );
    final previewCells = BoardGenerator.previewCellsForTemplates(
      arena.templateIds,
    );
    final previewTileCount = BoardGenerator.previewTileCountForTemplates(
      arena.templateIds,
    );
    final masterSeconds = (previewTileCount * 0.9).ceil();
    final standardSeconds = (previewTileCount * 1.5).ceil();
    final beginnerSeconds = previewTileCount * 3;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        constraints: const BoxConstraints(minHeight: 156),
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: selected
                ? <Color>[visualTheme.surfaceStrong, visualTheme.surfaceSoft]
                : <Color>[visualTheme.surfaceSoft, visualTheme.surfaceBase],
          ),
          border: Border.all(
            color: selected ? visualTheme.strokeStrong : visualTheme.strokeSoft,
          ),
          boxShadow: [
            BoxShadow(
              color: visualTheme.glow,
              blurRadius: selected ? 18 : 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 42,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: <Color>[
                              visualTheme.heroTop,
                              visualTheme.heroBottom,
                            ],
                          ),
                          border: Border.all(color: visualTheme.strokeSoft),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _ArenaSignaturePainter(theme: visualTheme),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      right: 12,
                      top: 5,
                      bottom: 5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            compactName,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: AppTheme.textPrimary,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 10.5,
                                  height: 1.05,
                                ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (var index = 0; index < 3; index++) ...[
                                Icon(
                                  index < stars
                                      ? Icons.star_rounded
                                      : Icons.star_border_rounded,
                                  size: 12,
                                  color: index < stars
                                      ? visualTheme.textAccent
                                      : Colors.white.withValues(alpha: 0.24),
                                ),
                                if (index != 2) const SizedBox(width: 2),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        arena.subtitle,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10.5,
                          color: visualTheme.textMuted,
                          height: 1.1,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      if (selected)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Icon(
                            Icons.check_circle_rounded,
                            size: 14,
                            color: visualTheme.textAccent,
                          ),
                        ),
                      Center(
                        child: SizedBox(
                          width: 84,
                          height: 64,
                          child: _ArenaPreview(
                            cells: previewCells,
                            selected: selected,
                            theme: visualTheme,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      _ArenaTargetsStrip(
                        masterLabel: _formatSeconds(masterSeconds),
                        standardLabel: _formatSeconds(standardSeconds),
                        beginnerLabel: _formatSeconds(beginnerSeconds),
                        theme: visualTheme,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatSeconds(int seconds) {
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

class _ArenaTargetsStrip extends StatelessWidget {
  const _ArenaTargetsStrip({
    required this.masterLabel,
    required this.standardLabel,
    required this.beginnerLabel,
    required this.theme,
  });

  final String masterLabel;
  final String standardLabel;
  final String beginnerLabel;
  final _ArenaCardTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            theme.previewTile.withValues(alpha: 0.12),
            Colors.black.withValues(alpha: 0.12),
          ],
        ),
        border: Border.all(color: theme.previewStroke.withValues(alpha: 0.7)),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ArenaTargetBadge(
              stars: 3,
              label: masterLabel,
              color: AppTheme.accent,
            ),
            _ArenaTargetDivider(color: theme.previewStroke),
            _ArenaTargetBadge(
              stars: 2,
              label: standardLabel,
              color: AppTheme.gold.withValues(alpha: 0.95),
            ),
            _ArenaTargetDivider(color: theme.previewStroke),
            _ArenaTargetBadge(
              stars: 1,
              label: beginnerLabel,
              color: AppTheme.warning,
            ),
          ],
        ),
      ),
    );
  }
}

class _ArenaTargetBadge extends StatelessWidget {
  const _ArenaTargetBadge({
    required this.stars,
    required this.label,
    required this.color,
  });

  final int stars;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$stars',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: color,
            fontSize: 8.5,
            fontWeight: FontWeight.w900,
            height: 1,
          ),
        ),
        const SizedBox(width: 1),
        Icon(Icons.star_rounded, size: 9, color: color),
        const SizedBox(width: 2),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppTheme.textPrimary.withValues(alpha: 0.9),
            fontSize: 8.5,
            fontWeight: FontWeight.w800,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class _ArenaTargetDivider extends StatelessWidget {
  const _ArenaTargetDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 10,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: color.withValues(alpha: 0.55),
    );
  }
}

class _ArenaPreview extends StatelessWidget {
  const _ArenaPreview({
    required this.cells,
    required this.selected,
    required this.theme,
  });

  final List<BoardPreviewCell> cells;
  final bool selected;
  final _ArenaCardTheme theme;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: theme.previewSurface,
        border: Border.all(color: theme.strokeSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: CustomPaint(
          painter: _ArenaPreviewPainter(
            cells: cells,
            selected: selected,
            theme: theme,
          ),
        ),
      ),
    );
  }
}

class _ArenaPreviewPainter extends CustomPainter {
  const _ArenaPreviewPainter({
    required this.cells,
    required this.selected,
    required this.theme,
  });

  final List<BoardPreviewCell> cells;
  final bool selected;
  final _ArenaCardTheme theme;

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
      ..color = theme.previewStroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    for (final cell in orderedCells) {
      final layerShift = cell.layer * (tileSize * 0.12);
      final x =
          offsetX + (((cell.column - minColumn) / 2) * tileSize) + layerShift;
      final y = offsetY + (((cell.row - minRow) / 2) * tileSize) - layerShift;
      final fillPaint = Paint()
        ..color = theme.previewTile.withValues(
          alpha: cell.layer > 0
              ? (selected ? 0.97 : 0.82)
              : (selected ? 0.82 : 0.58),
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
    return oldDelegate.cells != cells ||
        oldDelegate.selected != selected ||
        oldDelegate.theme != theme;
  }
}

class _ArenaSignaturePainter extends CustomPainter {
  const _ArenaSignaturePainter({required this.theme});

  final _ArenaCardTheme theme;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..color = theme.patternColor;
    final fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = theme.patternColor.withValues(alpha: 0.12);

    switch (theme.pattern) {
      case _ArenaPattern.orbit:
        final rect = Rect.fromCenter(
          center: Offset(size.width * 0.34, size.height * 0.5),
          width: size.width * 0.46,
          height: size.height * 0.42,
        );
        canvas.drawOval(rect, paint);
        canvas.drawCircle(
          Offset(size.width * 0.47, size.height * 0.35),
          size.height * 0.07,
          fillPaint,
        );
      case _ArenaPattern.ripple:
        for (var index = 0; index < 3; index++) {
          final y = size.height * (0.3 + (index * 0.18));
          final path = Path()
            ..moveTo(10, y)
            ..quadraticBezierTo(size.width * 0.3, y - 7, size.width * 0.54, y)
            ..quadraticBezierTo(
              size.width * 0.78,
              y + 7,
              size.width - 14,
              y - 1,
            );
          canvas.drawPath(path, paint);
        }
      case _ArenaPattern.arch:
        final path = Path()
          ..moveTo(size.width * 0.16, size.height * 0.74)
          ..lineTo(size.width * 0.16, size.height * 0.46)
          ..quadraticBezierTo(
            size.width * 0.38,
            size.height * 0.16,
            size.width * 0.6,
            size.height * 0.46,
          )
          ..lineTo(size.width * 0.6, size.height * 0.74);
        canvas.drawPath(path, paint);
      case _ArenaPattern.beam:
        for (var index = 0; index < 4; index++) {
          final x = size.width * (0.18 + (index * 0.1));
          canvas.drawLine(
            Offset(x, size.height * 0.2),
            Offset(x + 8, size.height * 0.78),
            paint,
          );
        }
      case _ArenaPattern.petals:
        final center = Offset(size.width * 0.34, size.height * 0.52);
        for (var index = 0; index < 4; index++) {
          final rect = Rect.fromCenter(
            center: center,
            width: size.width * (0.14 + (index.isEven ? 0.1 : 0.06)),
            height: size.height * 0.34,
          );
          canvas.save();
          canvas.translate(center.dx, center.dy);
          canvas.rotate(index * 0.85);
          canvas.translate(-center.dx, -center.dy);
          canvas.drawOval(rect, paint);
          canvas.restore();
        }
      case _ArenaPattern.grid:
        final rect = Rect.fromLTWH(
          size.width * 0.14,
          size.height * 0.22,
          size.width * 0.42,
          size.height * 0.48,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(10)),
          paint,
        );
        for (var index = 1; index < 3; index++) {
          final dx = rect.left + ((rect.width / 3) * index);
          canvas.drawLine(Offset(dx, rect.top), Offset(dx, rect.bottom), paint);
        }
        for (var index = 1; index < 2; index++) {
          final dy = rect.top + ((rect.height / 2) * index);
          canvas.drawLine(Offset(rect.left, dy), Offset(rect.right, dy), paint);
        }
    }
  }

  @override
  bool shouldRepaint(covariant _ArenaSignaturePainter oldDelegate) {
    return oldDelegate.theme != theme;
  }
}

enum _ArenaPattern { orbit, ripple, arch, beam, petals, grid }

@immutable
class _ArenaCardTheme {
  const _ArenaCardTheme({
    required this.heroTop,
    required this.heroBottom,
    required this.surfaceBase,
    required this.surfaceSoft,
    required this.surfaceStrong,
    required this.strokeSoft,
    required this.strokeStrong,
    required this.previewSurface,
    required this.previewStroke,
    required this.previewTile,
    required this.textAccent,
    required this.textMuted,
    required this.glow,
    required this.pattern,
    required this.patternColor,
  });

  final Color heroTop;
  final Color heroBottom;
  final Color surfaceBase;
  final Color surfaceSoft;
  final Color surfaceStrong;
  final Color strokeSoft;
  final Color strokeStrong;
  final Color previewSurface;
  final Color previewStroke;
  final Color previewTile;
  final Color textAccent;
  final Color textMuted;
  final Color glow;
  final _ArenaPattern pattern;
  final Color patternColor;

  static _ArenaCardTheme resolve({
    required BoardArenaConfig arena,
    required List<Color> familyColors,
    required ArenaSceneTheme sceneTheme,
  }) {
    final seed = _stableHash(arena.id);
    final accent = _mix(
      familyColors[1],
      familyColors[2],
      0.28 + ((seed % 37) / 100),
    );
    final support = _mix(
      familyColors[0],
      sceneTheme.highlight.withValues(alpha: 1),
      0.18 + (((seed >> 3) % 29) / 100),
    );
    final deep = _mix(
      sceneTheme.backgroundMid.withValues(alpha: 1),
      familyColors[0],
      0.42,
    );
    return _ArenaCardTheme(
      heroTop: support.withValues(alpha: 0.92),
      heroBottom: deep.withValues(alpha: 0.82),
      surfaceBase: deep.withValues(alpha: 0.36),
      surfaceSoft: support.withValues(alpha: 0.2),
      surfaceStrong: accent.withValues(alpha: 0.22),
      strokeSoft: accent.withValues(alpha: 0.14),
      strokeStrong: accent.withValues(alpha: 0.34),
      previewSurface: Colors.black.withValues(alpha: 0.16),
      previewStroke: accent.withValues(alpha: 0.24),
      previewTile: accent,
      textAccent: accent,
      textMuted: AppTheme.textMuted.withValues(alpha: 0.9),
      glow: accent.withValues(alpha: 0.18),
      pattern: _ArenaPattern.values[seed % _ArenaPattern.values.length],
      patternColor: familyColors[2].withValues(alpha: 0.11),
    );
  }

  static int _stableHash(String value) {
    var hash = 0x811C9DC5;
    for (final unit in value.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return hash;
  }

  static Color _mix(Color a, Color b, double t) {
    return Color.lerp(a, b, t.clamp(0.0, 1.0)) ?? a;
  }
}
