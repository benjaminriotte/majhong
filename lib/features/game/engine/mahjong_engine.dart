import '../models/board_model.dart';
import '../models/tile_model.dart';
import 'move_validator.dart';

class MahjongEngine {
  MahjongEngine({MoveValidator? validator})
    : _validator = validator ?? MoveValidator();

  final MoveValidator _validator;

  bool isFree(TileModel tile, BoardModel board) =>
      _validator.isTileFree(tile, board);

  bool canMatch(TileModel a, TileModel b, BoardModel board) =>
      _validator.isValidPair(a, b, board);

  List<List<TileModel>> availablePairs(BoardModel board) =>
      _validator.availablePairs(board);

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
}
