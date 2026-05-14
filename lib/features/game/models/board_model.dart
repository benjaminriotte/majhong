import 'tile_model.dart';

class BoardModel {
  BoardModel({required this.tiles, required this.rows, required this.columns});

  final List<TileModel> tiles;
  final int rows;
  final int columns;

  List<TileModel> get activeTiles =>
      tiles.where((tile) => !tile.isRemoved).toList(growable: false);

  int get minRow => tiles.fold<int>(
    tiles.first.row,
    (value, tile) => tile.row < value ? tile.row : value,
  );

  int get maxRow => tiles.fold<int>(
    tiles.first.row,
    (value, tile) => tile.row > value ? tile.row : value,
  );

  int get minColumn => tiles.fold<int>(
    tiles.first.column,
    (value, tile) => tile.column < value ? tile.column : value,
  );

  int get maxColumn => tiles.fold<int>(
    tiles.first.column,
    (value, tile) => tile.column > value ? tile.column : value,
  );

  int get logicalHeight => (maxRow - minRow) + 2;

  int get logicalWidth => (maxColumn - minColumn) + 2;

  int get maxLayer => tiles.fold<int>(
    0,
    (value, tile) => tile.layer > value ? tile.layer : value,
  );

  bool get isCleared => activeTiles.isEmpty;

  BoardModel copyWith({List<TileModel>? tiles, int? rows, int? columns}) {
    return BoardModel(
      tiles: tiles ?? this.tiles,
      rows: rows ?? this.rows,
      columns: columns ?? this.columns,
    );
  }
}
