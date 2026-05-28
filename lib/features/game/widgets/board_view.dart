import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../controllers/game_controller.dart';
import '../models/tile_model.dart';
import 'tile_widget.dart';

class BoardView extends StatelessWidget {
  const BoardView({super.key, required this.controller, this.visibleTileCount});

  static const _horizontalStrideFactor = 0.918;
  static const _verticalStrideFactor = 0.938;
  static const _boardHorizontalPadding = 0.0;
  static const _boardVerticalPadding = 2.0;

  final GameController controller;
  final int? visibleTileCount;

  @override
  Widget build(BuildContext context) {
    final board = controller.board;
    if (board == null) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        const depthShiftX = 0.0;
        const depthShiftY = 0.0;
        const tileAspectRatio = 1.5;
        final availableWidth = math.max(
          1.0,
          constraints.maxWidth - (_boardHorizontalPadding * 2),
        );
        final availableHeight = math.max(
          1.0,
          constraints.maxHeight - (_boardVerticalPadding * 2),
        );

        final layoutTiles = board.tiles.toList(growable: false)
          ..sort((a, b) {
            final layerCompare = a.layer.compareTo(b.layer);
            if (layerCompare != 0) {
              return layerCompare;
            }
            final rowCompare = a.row.compareTo(b.row);
            if (rowCompare != 0) {
              return rowCompare;
            }
            return a.column.compareTo(b.column);
          });
        final sortedTiles = board.activeTiles.toList(growable: false)
          ..sort((a, b) {
            final layerCompare = a.layer.compareTo(b.layer);
            if (layerCompare != 0) {
              return layerCompare;
            }
            final rowCompare = a.row.compareTo(b.row);
            if (rowCompare != 0) {
              return rowCompare;
            }
            return a.column.compareTo(b.column);
          });
        final clampedVisibleTileCount = visibleTileCount == null
            ? sortedTiles.length
            : visibleTileCount!.clamp(0, sortedTiles.length);
        final visibleTileIds = sortedTiles
            .take(clampedVisibleTileCount)
            .map((tile) => tile.id)
            .toSet();
        final removingPairs = controller.removingPairs
            .map(
              (pairIds) => sortedTiles
                  .where(
                    (candidate) =>
                        pairIds.contains(candidate.id) &&
                        visibleTileIds.contains(candidate.id),
                  )
                  .toList(growable: false),
            )
            .where((pair) => pair.length == 2)
            .toList(growable: false);
        final restingTiles = sortedTiles
            .where(
              (candidate) =>
                  visibleTileIds.contains(candidate.id) &&
                  !controller.removingTileIds.contains(candidate.id),
            )
            .toList(growable: false);

        final unitMetrics = _measureUnitBoard(
          tiles: layoutTiles,
          tileAspectRatio: tileAspectRatio,
          tileWidthUnits: 1,
        );

        final maxTileWidth =
            (availableWidth - 1 - (board.maxLayer * depthShiftX)) /
            unitMetrics.widthUnits;
        final maxTileHeight =
            (availableHeight - 1 - (board.maxLayer * depthShiftY)) /
            unitMetrics.heightUnits;
        var tileWidth = math.min(maxTileWidth, maxTileHeight);
        var boardMetrics = _measureBoard(
          tiles: layoutTiles,
          tileWidth: tileWidth,
          tileHeight: tileWidth * tileAspectRatio,
          depthShiftX: depthShiftX,
          depthShiftY: depthShiftY,
          viewportWidth: availableWidth - 1,
          viewportHeight: availableHeight - 1,
        );
        final actualBoardSize = _measureBoardSize(
          tiles: layoutTiles,
          tileWidth: tileWidth,
          tileHeight: tileWidth * tileAspectRatio,
          depthShiftX: depthShiftX,
          depthShiftY: depthShiftY,
        );
        final widthScale = (availableWidth - 4) / actualBoardSize.width;
        final heightScale = (availableHeight - 4) / actualBoardSize.height;

        // Favor width, but keep a stricter vertical fit so edge tiles stay visible.
        tileWidth *= math.min(widthScale * 1.02, heightScale * 1.0);
        boardMetrics = _measureBoard(
          tiles: layoutTiles,
          tileWidth: tileWidth,
          tileHeight: tileWidth * tileAspectRatio,
          depthShiftX: depthShiftX,
          depthShiftY: depthShiftY,
          viewportWidth: availableWidth - 1,
          viewportHeight: availableHeight - 1,
        );

        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _boardHorizontalPadding,
            vertical: _boardVerticalPadding,
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _BoardStagePainter()),
              ),
              for (final tile in restingTiles)
                _buildTile(
                  tile: tile,
                  tileWidth: tileWidth,
                  tileHeight: tileWidth * tileAspectRatio,
                  depthShiftX: depthShiftX,
                  depthShiftY: depthShiftY,
                  offsetX: boardMetrics.offsetX,
                  offsetY: boardMetrics.offsetY,
                  viewportWidth: constraints.maxWidth,
                  viewportHeight: constraints.maxHeight,
                  removingPairs: removingPairs,
                  revealIndex: sortedTiles.indexOf(tile),
                  entryFromLeft:
                      tile.column <= ((board.minColumn + board.maxColumn) / 2),
                ),
              for (final removingPair in removingPairs)
                for (final tile in removingPair)
                  _buildTile(
                    tile: tile,
                    tileWidth: tileWidth,
                    tileHeight: tileWidth * tileAspectRatio,
                    depthShiftX: depthShiftX,
                    depthShiftY: depthShiftY,
                    offsetX: boardMetrics.offsetX,
                    offsetY: boardMetrics.offsetY,
                    viewportWidth: constraints.maxWidth,
                    viewportHeight: constraints.maxHeight,
                    removingPairs: removingPairs,
                    revealIndex: sortedTiles.indexOf(tile),
                    entryFromLeft:
                        tile.column <=
                        ((board.minColumn + board.maxColumn) / 2),
                  ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTile({
    required TileModel tile,
    required double tileWidth,
    required double tileHeight,
    required double depthShiftX,
    required double depthShiftY,
    required double offsetX,
    required double offsetY,
    required double viewportWidth,
    required double viewportHeight,
    required List<List<TileModel>> removingPairs,
    required int revealIndex,
    required bool entryFromLeft,
  }) {
    final strideX = _tileStrideX(tileWidth);
    final strideY = _tileStrideY(tileHeight);
    final baseTop =
        (tile.row / 2) * strideY - tile.layer * depthShiftY + offsetY;
    final baseLeft =
        (tile.column / 2) * strideX + tile.layer * depthShiftX + offsetX;
    final removalBatchIndex = removingPairs.indexWhere(
      (pair) => pair.any((candidate) => candidate.id == tile.id),
    );
    final removingPair = removalBatchIndex == -1
        ? const <TileModel>[]
        : removingPairs[removalBatchIndex];
    final removingIndex = removingPair.indexWhere(
      (candidate) => candidate.id == tile.id,
    );
    final removalTarget = removingIndex == -1 || removingPair.length != 2
        ? null
        : _removalTarget(
            batchIndex: removalBatchIndex,
            pairIndex: _pairVisualIndex(
              removingPair: removingPair,
              tileId: tile.id,
              strideX: strideX,
              depthShiftX: depthShiftX,
              offsetX: offsetX,
            ),
            tileWidth: tileWidth,
            tileHeight: tileHeight,
            viewportWidth: viewportWidth,
            viewportHeight: viewportHeight,
          );
    final top = removalTarget?.dy ?? baseTop;
    final left = removalTarget?.dx ?? baseLeft;

    return AnimatedPositioned(
      key: ValueKey(tile.id),
      duration: Duration(milliseconds: removalTarget == null ? 220 : 360),
      curve: removalTarget == null
          ? Curves.easeOutCubic
          : Curves.easeInOutCubic,
      top: top,
      left: left,
      width: tileWidth,
      height: tileHeight,
      child: TileWidget(
        tile: tile,
        isFree: controller.isTileFreeById(tile.id),
        isSelected: controller.selectedTileId == tile.id,
        isHinted: controller.hintedTileIds.contains(tile.id),
        isRemoving: controller.removingTileIds.contains(tile.id),
        revealIndex: revealIndex,
        removingPairIndex: removingIndex == -1
            ? null
            : _pairVisualIndex(
                removingPair: removingPair,
                tileId: tile.id,
                strideX: strideX,
                depthShiftX: depthShiftX,
                offsetX: offsetX,
              ),
        hasError: controller.lastErrorTileId == tile.id,
        isFinalWindow: controller.isFinalWindow,
        entryFromLeft: entryFromLeft,
        onTap: () => controller.onTileTapped(tile.id),
      ),
    );
  }

  int _pairVisualIndex({
    required List<TileModel> removingPair,
    required String tileId,
    required double strideX,
    required double depthShiftX,
    required double offsetX,
  }) {
    final ordered = removingPair.toList(growable: false)
      ..sort((a, b) {
        final leftA =
            (a.column / 2) * strideX + a.layer * depthShiftX + offsetX;
        final leftB =
            (b.column / 2) * strideX + b.layer * depthShiftX + offsetX;
        return leftA.compareTo(leftB);
      });
    return ordered.indexWhere((tile) => tile.id == tileId);
  }

  Offset _removalTarget({
    required int batchIndex,
    required int pairIndex,
    required double tileWidth,
    required double tileHeight,
    required double viewportWidth,
    required double viewportHeight,
  }) {
    final overlap = tileWidth * 0.18;
    final groupWidth = (tileWidth * 2) - overlap;
    final leftStart = (viewportWidth - groupWidth) / 2;
    final top =
        ((viewportHeight - tileHeight) / 2) + _removalBatchYOffset(batchIndex);
    final left = pairIndex <= 0 ? leftStart : leftStart + tileWidth - overlap;
    return Offset(left, top);
  }

  double _removalBatchYOffset(int batchIndex) {
    if (batchIndex <= 0) {
      return 0;
    }
    final lane = ((batchIndex + 1) ~/ 2).toDouble();
    final direction = batchIndex.isOdd ? -1.0 : 1.0;
    return direction * lane * 18;
  }

  _BoardMetrics _measureBoard({
    required List<TileModel> tiles,
    required double tileWidth,
    required double tileHeight,
    required double depthShiftX,
    required double depthShiftY,
    required double viewportWidth,
    required double viewportHeight,
  }) {
    if (tiles.isEmpty) {
      return const _BoardMetrics(offsetX: 0, offsetY: 0);
    }

    var minLeft = double.infinity;
    var minTop = double.infinity;
    var maxRight = double.negativeInfinity;
    var maxBottom = double.negativeInfinity;

    final strideX = _tileStrideX(tileWidth);
    final strideY = _tileStrideY(tileHeight);

    for (final tile in tiles) {
      final top = (tile.row / 2) * strideY - tile.layer * depthShiftY;
      final left = (tile.column / 2) * strideX + tile.layer * depthShiftX;
      minLeft = math.min(minLeft, left);
      minTop = math.min(minTop, top);
      maxRight = math.max(maxRight, left + tileWidth);
      maxBottom = math.max(maxBottom, top + tileHeight);
    }

    final boardWidth = maxRight - minLeft;
    final boardHeight = maxBottom - minTop;
    return _BoardMetrics(
      offsetX: ((viewportWidth - boardWidth) / 2) - minLeft,
      offsetY: ((viewportHeight - boardHeight) / 2) - minTop,
    );
  }

  Size _measureBoardSize({
    required List<TileModel> tiles,
    required double tileWidth,
    required double tileHeight,
    required double depthShiftX,
    required double depthShiftY,
  }) {
    if (tiles.isEmpty) {
      return const Size(1, 1);
    }

    var minLeft = double.infinity;
    var minTop = double.infinity;
    var maxRight = double.negativeInfinity;
    var maxBottom = double.negativeInfinity;

    final strideX = _tileStrideX(tileWidth);
    final strideY = _tileStrideY(tileHeight);

    for (final tile in tiles) {
      final top = (tile.row / 2) * strideY - tile.layer * depthShiftY;
      final left = (tile.column / 2) * strideX + tile.layer * depthShiftX;
      minLeft = math.min(minLeft, left);
      minTop = math.min(minTop, top);
      maxRight = math.max(maxRight, left + tileWidth);
      maxBottom = math.max(maxBottom, top + tileHeight);
    }

    return Size(maxRight - minLeft, maxBottom - minTop);
  }

  _BoardUnitMetrics _measureUnitBoard({
    required List<TileModel> tiles,
    required double tileAspectRatio,
    required double tileWidthUnits,
  }) {
    if (tiles.isEmpty) {
      return const _BoardUnitMetrics(widthUnits: 1, heightUnits: 1.38);
    }

    var minLeft = double.infinity;
    var minTop = double.infinity;
    var maxRight = double.negativeInfinity;
    var maxBottom = double.negativeInfinity;

    for (final tile in tiles) {
      final top = (tile.row / 2) * (tileAspectRatio * _verticalStrideFactor);
      final left =
          (tile.column / 2) * (tileWidthUnits * _horizontalStrideFactor);
      minLeft = math.min(minLeft, left);
      minTop = math.min(minTop, top);
      maxRight = math.max(maxRight, left + 1);
      maxBottom = math.max(maxBottom, top + tileAspectRatio);
    }

    return _BoardUnitMetrics(
      widthUnits: maxRight - minLeft,
      heightUnits: maxBottom - minTop,
    );
  }

  double _tileStrideX(double tileWidth) => tileWidth - _faceDepthX(tileWidth);

  double _tileStrideY(double tileHeight) =>
      tileHeight - _faceDepthY(tileHeight);

  double _faceDepthX(double tileWidth) => (tileWidth * 0.082).clamp(4.2, 6.6);

  double _faceDepthY(double tileHeight) => (tileHeight * 0.062).clamp(4.0, 6.8);
}

class _BoardMetrics {
  const _BoardMetrics({required this.offsetX, required this.offsetY});

  final double offsetX;
  final double offsetY;
}

class _BoardUnitMetrics {
  const _BoardUnitMetrics({
    required this.widthUnits,
    required this.heightUnits,
  });

  final double widthUnits;
  final double heightUnits;
}

class _BoardStagePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final vignette = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0, -0.08),
        radius: 1.08,
        colors: [
          Colors.transparent,
          Colors.transparent,
          Colors.black.withValues(alpha: 0.1),
        ],
        stops: const [0.0, 0.76, 1.0],
      ).createShader(rect);
    canvas.drawRect(rect, vignette);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
