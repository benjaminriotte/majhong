import '../models/board_model.dart';
import '../models/tile_model.dart';
import 'move_validator.dart';

class MahjongEngine {
  MahjongEngine({MoveValidator? validator})
    : _validator = validator ?? MoveValidator();

  final MoveValidator _validator;

  bool isFree(
    TileModel tile,
    BoardModel board, {
    TileModel? ignoringLateralBlocker,
  }) => _validator.isTileFree(
    tile,
    board,
    ignoringLateralBlocker: ignoringLateralBlocker,
  );

  bool canMatch(
    TileModel a,
    TileModel b,
    BoardModel board, {
    bool allowSideReleaseBetweenPair = false,
  }) => _validator.isValidPair(
    a,
    b,
    board,
    allowSideReleaseBetweenPair: allowSideReleaseBetweenPair,
  );

  List<List<TileModel>> availablePairs(BoardModel board) =>
      _validator.availablePairs(board);

  bool matchesSymbols(TileModel a, TileModel b) {
    if (a.symbol == b.symbol) {
      return true;
    }
    return _matchGroup(a.symbol) == _matchGroup(b.symbol);
  }

  BoardModel removePair(BoardModel board, TileModel a, TileModel b) {
    final updated = board.tiles
        .map((tile) {
          if (tile.id == a.id || tile.id == b.id) {
            return tile.copyWith(isRemoved: true);
          }
          return tile;
        })
        .toList(growable: false);

    return board.copyWith(tiles: updated);
  }

  TileModel? findById(BoardModel board, String id) {
    for (final tile in board.tiles) {
      if (tile.id == id) {
        return tile;
      }
    }
    return null;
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
}
