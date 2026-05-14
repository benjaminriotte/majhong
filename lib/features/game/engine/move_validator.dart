import '../models/board_model.dart';
import '../models/tile_model.dart';

class MoveValidator {
  bool isTileFree(TileModel tile, BoardModel board) {
    if (tile.isRemoved) {
      return false;
    }

    final hasAbove = board.tiles.any(
      (candidate) =>
          !candidate.isRemoved &&
          candidate.layer > tile.layer &&
          _overlaps(tile, candidate),
    );

    final hasLeft = board.tiles.any(
      (candidate) =>
          !candidate.isRemoved &&
          candidate.layer == tile.layer &&
          candidate.column + 2 == tile.column &&
          _rowsOverlap(tile, candidate),
    );

    final hasRight = board.tiles.any(
      (candidate) =>
          !candidate.isRemoved &&
          candidate.layer == tile.layer &&
          candidate.column == tile.column + 2 &&
          _rowsOverlap(tile, candidate),
    );

    return !hasAbove && !(hasLeft && hasRight);
  }

  bool isValidPair(TileModel a, TileModel b, BoardModel board) {
    if (a.id == b.id) {
      return false;
    }
    return _matches(a, b) && isTileFree(a, board) && isTileFree(b, board);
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

  bool _overlaps(TileModel a, TileModel b) {
    return _rangesOverlap(a.column, a.column + 2, b.column, b.column + 2) &&
        _rangesOverlap(a.row, a.row + 2, b.row, b.row + 2);
  }

  bool _rowsOverlap(TileModel a, TileModel b) {
    return _rangesOverlap(a.row, a.row + 2, b.row, b.row + 2);
  }

  bool _rangesOverlap(int startA, int endA, int startB, int endB) {
    return startA < endB && startB < endA;
  }
}
