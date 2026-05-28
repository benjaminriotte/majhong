import '../models/board_model.dart';
import '../models/tile_model.dart';

class MoveValidator {
  static const double _tileWidth = 1.0;
  static const double _tileHeight = 1.5;
  static const double _horizontalStride = 1.0;
  static const double _verticalStride = 1.5;
  static const double _layerShiftX = 0.0;
  static const double _layerShiftY = 0.0;
  static const double _sideCoverageThreshold = 0.5;
  static const double _cornerAreaThreshold = 0.25;

  bool isTileFree(
    TileModel tile,
    BoardModel board, {
    TileModel? ignoringLateralBlocker,
  }) {
    if (tile.isRemoved) {
      return false;
    }

    final hasCoveringTile = board.tiles.any(
      (candidate) =>
          candidate.id != tile.id &&
          !candidate.isRemoved &&
          _visuallyCovers(
            tile,
            candidate,
            ignoringLateralBlocker: ignoringLateralBlocker,
          ),
    );

    final hasLeft = board.tiles.any(
      (candidate) =>
          !candidate.isRemoved &&
          candidate.id != ignoringLateralBlocker?.id &&
          _blocksLeftSide(tile, candidate),
    );

    final hasRight = board.tiles.any(
      (candidate) =>
          !candidate.isRemoved &&
          candidate.id != ignoringLateralBlocker?.id &&
          _blocksRightSide(tile, candidate),
    );

    return !hasCoveringTile && !(hasLeft && hasRight);
  }

  bool isValidPair(
    TileModel a,
    TileModel b,
    BoardModel board, {
    bool allowSideReleaseBetweenPair = false,
  }) {
    if (a.id == b.id) {
      return false;
    }
    if (!_matches(a, b)) {
      return false;
    }

    return isTileFree(
          a,
          board,
          ignoringLateralBlocker: allowSideReleaseBetweenPair ? b : null,
        ) &&
        isTileFree(
          b,
          board,
          ignoringLateralBlocker: allowSideReleaseBetweenPair ? a : null,
        );
  }

  List<List<TileModel>> availablePairs(BoardModel board) {
    final freeTiles = board.activeTiles
        .where((tile) => isTileFree(tile, board))
        .toList(growable: false);
    final pairs = <List<TileModel>>[];

    for (var i = 0; i < freeTiles.length; i++) {
      for (var j = i + 1; j < freeTiles.length; j++) {
        if (_matches(freeTiles[i], freeTiles[j])) {
          pairs.add([freeTiles[i], freeTiles[j]]);
        }
      }
    }
    return pairs;
  }

  bool _matches(TileModel a, TileModel b) {
    if (a.symbol == b.symbol) {
      return true;
    }
    return _matchGroup(a.symbol) == _matchGroup(b.symbol);
  }

  String _matchGroup(String symbol) {
    if (symbol.startsWith('F')) {
      return 'FLOWER';
    }
    if (symbol.startsWith('S')) {
      return 'SEASON';
    }
    return symbol;
  }

  bool _visuallyCovers(
    TileModel tile,
    TileModel candidate, {
    TileModel? ignoringLateralBlocker,
  }) {
    if (!_isPaintedAfter(tile, candidate)) {
      return false;
    }

    final tileRect = _footprintFor(tile);
    final candidateRect = _footprintFor(candidate);
    final overlapLeft = tileRect.left > candidateRect.left
        ? tileRect.left
        : candidateRect.left;
    final overlapTop = tileRect.top > candidateRect.top
        ? tileRect.top
        : candidateRect.top;
    final overlapRight = tileRect.right < candidateRect.right
        ? tileRect.right
        : candidateRect.right;
    final overlapBottom = tileRect.bottom < candidateRect.bottom
        ? tileRect.bottom
        : candidateRect.bottom;
    final overlapWidth = overlapRight - overlapLeft;
    final overlapHeight = overlapBottom - overlapTop;

    if (overlapWidth <= 0 || overlapHeight <= 0) {
      return false;
    }

    final overlapWidthRatio = overlapWidth / tileRect.width;
    final overlapHeightRatio = overlapHeight / tileRect.height;
    final overlapAreaRatio = overlapWidthRatio * overlapHeightRatio;
    if (overlapWidthRatio >= 0.999 && overlapHeightRatio >= 0.999) {
      return true;
    }

    if (_isSameLayerLateralCover(tile, candidate)) {
      if (candidate.id == ignoringLateralBlocker?.id) {
        return false;
      }
      return overlapWidthRatio >= _sideCoverageThreshold;
    }

    if (candidate.column == tile.column) {
      return overlapHeightRatio >= _sideCoverageThreshold;
    }
    if (candidate.row == tile.row) {
      return overlapWidthRatio >= _sideCoverageThreshold;
    }
    return overlapAreaRatio >= _cornerAreaThreshold;
  }

  bool _isSameLayerLateralCover(TileModel tile, TileModel candidate) {
    return candidate.layer == tile.layer &&
        candidate.row == tile.row &&
        candidate.column != tile.column;
  }

  bool _isPaintedAfter(TileModel tile, TileModel candidate) {
    if (candidate.layer != tile.layer) {
      return candidate.layer > tile.layer;
    }
    if (candidate.row != tile.row) {
      return candidate.row > tile.row;
    }
    return candidate.column > tile.column;
  }

  _VisualRect _footprintFor(TileModel tile) {
    final tileLeft =
        (tile.column / 2) * _horizontalStride + (tile.layer * _layerShiftX);
    final tileTop =
        (tile.row / 2) * _verticalStride - (tile.layer * _layerShiftY);
    return _VisualRect(
      left: tileLeft,
      top: tileTop,
      right: tileLeft + _tileWidth,
      bottom: tileTop + _tileHeight,
    );
  }

  bool _rowsOverlap(TileModel a, TileModel b) {
    return _rangesOverlap(a.row, a.row + 2, b.row, b.row + 2);
  }

  bool _blocksLeftSide(TileModel tile, TileModel candidate) {
    return candidate.layer == tile.layer &&
        candidate.column < tile.column &&
        candidate.column + 2 >= tile.column &&
        _rowsOverlap(tile, candidate);
  }

  bool _blocksRightSide(TileModel tile, TileModel candidate) {
    return candidate.layer == tile.layer &&
        candidate.column > tile.column &&
        candidate.column <= tile.column + 2 &&
        _rowsOverlap(tile, candidate);
  }

  bool _rangesOverlap(int startA, int endA, int startB, int endB) {
    return startA < endB && startB < endA;
  }
}

class _VisualRect {
  const _VisualRect({
    required this.left,
    required this.top,
    required this.right,
    required this.bottom,
  });

  final double left;
  final double top;
  final double right;
  final double bottom;

  double get width => right - left;

  double get height => bottom - top;
}
