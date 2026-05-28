import 'package:flutter_test/flutter_test.dart';
import 'package:majhong/features/game/engine/board_generator.dart';
import 'package:majhong/features/game/engine/move_validator.dart';
import 'package:majhong/features/game/models/board_model.dart';
import 'package:majhong/features/game/models/tile_model.dart';

void main() {
  group('Mahjong rules', () {
    test('generator builds multiple valid symbolic board variants', () {
      final generator = BoardGenerator();
      final validator = MoveValidator();
      final tileCounts = <int>{};
      final footprints = <String>{};

      for (var i = 0; i < 12; i++) {
        final board = generator.generate(
          rows: 0,
          columns: 0,
          nearMissIntensity: 0.5,
        );

        expect(board.tiles.length, greaterThanOrEqualTo(24));
        expect(board.tiles.length.isEven, isTrue);

        tileCounts.add(board.tiles.length);
        footprints.add('${board.rows}x${board.columns}');

        final counts = <String, int>{};
        for (final tile in board.tiles) {
          counts.update(tile.symbol, (value) => value + 1, ifAbsent: () => 1);
        }

        for (final entry in counts.entries) {
          expect(entry.value, inInclusiveRange(1, 4));
        }

        final freeTiles = board.activeTiles
            .where((tile) => validator.isTileFree(tile, board))
            .length;
        final availablePairs = validator.availablePairs(board).length;
        expect(freeTiles, greaterThanOrEqualTo(8));
        expect(availablePairs, greaterThanOrEqualTo(4));
      }

      expect(tileCounts.length + footprints.length, greaterThan(2));
    });

    test('tile is blocked by any overlapping tile above', () {
      final validator = MoveValidator();
      final board = BoardModel(
        rows: 4,
        columns: 4,
        tiles: const [
          TileModel(id: 'base', symbol: 'B1', row: 2, column: 2, layer: 0),
          TileModel(id: 'top', symbol: 'B2', row: 3, column: 3, layer: 1),
        ],
      );

      expect(validator.isTileFree(board.tiles.first, board), isFalse);
    });

    test('side coverage blocks only from 50 percent overlap', () {
      final validator = MoveValidator();
      final belowThreshold = BoardModel(
        rows: 8,
        columns: 8,
        tiles: const [
          TileModel(id: 'base', symbol: 'B1', row: 2, column: 2, layer: 0),
          TileModel(id: 'top', symbol: 'B2', row: 2, column: 4, layer: 1),
        ],
      );
      final atThreshold = BoardModel(
        rows: 8,
        columns: 8,
        tiles: const [
          TileModel(id: 'base', symbol: 'B1', row: 2, column: 2, layer: 0),
          TileModel(id: 'top', symbol: 'B2', row: 2, column: 3, layer: 1),
        ],
      );

      expect(
        validator.isTileFree(belowThreshold.tiles.first, belowThreshold),
        isTrue,
      );
      expect(
        validator.isTileFree(atThreshold.tiles.first, atThreshold),
        isFalse,
      );
    });

    test('corner coverage blocks only from one quarter overlap', () {
      final validator = MoveValidator();
      final belowThreshold = BoardModel(
        rows: 8,
        columns: 8,
        tiles: const [
          TileModel(id: 'base', symbol: 'B1', row: 2, column: 2, layer: 0),
          TileModel(id: 'top', symbol: 'B2', row: 4, column: 4, layer: 1),
        ],
      );
      final atThreshold = BoardModel(
        rows: 8,
        columns: 8,
        tiles: const [
          TileModel(id: 'base', symbol: 'B1', row: 2, column: 2, layer: 0),
          TileModel(id: 'top', symbol: 'B2', row: 3, column: 3, layer: 1),
        ],
      );

      expect(
        validator.isTileFree(belowThreshold.tiles.first, belowThreshold),
        isTrue,
      );
      expect(
        validator.isTileFree(atThreshold.tiles.first, atThreshold),
        isFalse,
      );
    });

    test(
      'tile is blocked only when both left and right sides are occupied',
      () {
        final validator = MoveValidator();
        final board = BoardModel(
          rows: 4,
          columns: 8,
          tiles: const [
            TileModel(id: 'left', symbol: 'B1', row: 2, column: 0, layer: 0),
            TileModel(id: 'center', symbol: 'B2', row: 2, column: 2, layer: 0),
            TileModel(id: 'right', symbol: 'B3', row: 2, column: 4, layer: 0),
          ],
        );

        expect(validator.isTileFree(board.tiles[1], board), isFalse);

        final oneSideOpen = BoardModel(
          rows: 4,
          columns: 8,
          tiles: const [
            TileModel(id: 'center', symbol: 'B2', row: 2, column: 2, layer: 0),
            TileModel(id: 'right', symbol: 'B3', row: 2, column: 4, layer: 0),
          ],
        );

        expect(
          validator.isTileFree(oneSideOpen.tiles.first, oneSideOpen),
          isTrue,
        );
      },
    );

    test('partial side overlap still blocks the corresponding side', () {
      final validator = MoveValidator();
      final board = BoardModel(
        rows: 6,
        columns: 8,
        tiles: const [
          TileModel(id: 'left', symbol: 'B1', row: 2, column: 1, layer: 0),
          TileModel(id: 'center', symbol: 'B2', row: 2, column: 2, layer: 0),
          TileModel(id: 'right', symbol: 'B3', row: 2, column: 4, layer: 0),
        ],
      );

      expect(validator.isTileFree(board.tiles[1], board), isFalse);

      final rightOnly = BoardModel(
        rows: 6,
        columns: 8,
        tiles: const [
          TileModel(id: 'center', symbol: 'B2', row: 2, column: 2, layer: 0),
          TileModel(id: 'right', symbol: 'B3', row: 2, column: 4, layer: 0),
        ],
      );

      expect(validator.isTileFree(rightOnly.tiles.first, rightOnly), isTrue);
    });

    test(
      'same-layer vertical overlap below 50 percent does not block the tile',
      () {
        final validator = MoveValidator();
        final board = BoardModel(
          rows: 6,
          columns: 8,
          tiles: const [
            TileModel(id: 'back', symbol: 'B1', row: 2, column: 2, layer: 0),
            TileModel(id: 'front', symbol: 'B2', row: 4, column: 2, layer: 0),
          ],
        );

        expect(validator.isTileFree(board.tiles[0], board), isTrue);
        expect(validator.isTileFree(board.tiles[1], board), isTrue);
      },
    );

    test(
      'same-layer diagonal overlap below one quarter does not block the tile',
      () {
        final validator = MoveValidator();
        final board = BoardModel(
          rows: 8,
          columns: 8,
          tiles: const [
            TileModel(id: 'back', symbol: 'B1', row: 2, column: 2, layer: 0),
            TileModel(id: 'front', symbol: 'B2', row: 4, column: 3, layer: 0),
          ],
        );

        expect(validator.isTileFree(board.tiles[0], board), isTrue);
      },
    );

    test(
      'same-row visual overlap blocks from 50 percent unless selected as adjacent pair',
      () {
        final validator = MoveValidator();
        final board = BoardModel(
          rows: 6,
          columns: 8,
          tiles: const [
            TileModel(id: 'back', symbol: 'B2', row: 2, column: 2, layer: 0),
            TileModel(id: 'front', symbol: 'B2', row: 2, column: 3, layer: 0),
          ],
        );

        expect(validator.isTileFree(board.tiles[0], board), isFalse);
        expect(
          validator.isValidPair(
            board.tiles[0],
            board.tiles[1],
            board,
            allowSideReleaseBetweenPair: true,
          ),
          isTrue,
        );
      },
    );

    test(
      'selected matching tile can release the adjacent side without lifting vertical blocking',
      () {
        final validator = MoveValidator();
        final sideReleasedBoard = BoardModel(
          rows: 4,
          columns: 10,
          tiles: const [
            TileModel(
              id: 'selected',
              symbol: 'B2',
              row: 2,
              column: 2,
              layer: 0,
            ),
            TileModel(id: 'pair', symbol: 'B2', row: 2, column: 4, layer: 0),
            TileModel(id: 'right', symbol: 'B3', row: 2, column: 6, layer: 0),
          ],
        );

        expect(
          validator.isTileFree(sideReleasedBoard.tiles[1], sideReleasedBoard),
          isFalse,
        );
        expect(
          validator.isValidPair(
            sideReleasedBoard.tiles[0],
            sideReleasedBoard.tiles[1],
            sideReleasedBoard,
            allowSideReleaseBetweenPair: true,
          ),
          isTrue,
        );

        final coveredBoard = BoardModel(
          rows: 6,
          columns: 10,
          tiles: const [
            TileModel(
              id: 'selected',
              symbol: 'B2',
              row: 2,
              column: 2,
              layer: 0,
            ),
            TileModel(id: 'pair', symbol: 'B2', row: 2, column: 4, layer: 0),
            TileModel(id: 'right', symbol: 'B3', row: 2, column: 6, layer: 0),
            TileModel(id: 'top', symbol: 'C1', row: 3, column: 5, layer: 1),
          ],
        );

        expect(
          validator.isValidPair(
            coveredBoard.tiles[0],
            coveredBoard.tiles[1],
            coveredBoard,
            allowSideReleaseBetweenPair: true,
          ),
          isFalse,
        );
      },
    );

    test('selected tile does not release a non adjacent matching tile', () {
      final validator = MoveValidator();
      final board = BoardModel(
        rows: 6,
        columns: 12,
        tiles: const [
          TileModel(id: 'selected', symbol: 'B2', row: 2, column: 0, layer: 0),
          TileModel(id: 'middle', symbol: 'C1', row: 2, column: 2, layer: 0),
          TileModel(id: 'pair', symbol: 'B2', row: 2, column: 4, layer: 0),
          TileModel(id: 'right', symbol: 'D1', row: 2, column: 6, layer: 0),
        ],
      );

      expect(validator.isTileFree(board.tiles[2], board), isFalse);
      expect(
        validator.isValidPair(
          board.tiles[0],
          board.tiles[2],
          board,
          allowSideReleaseBetweenPair: true,
        ),
        isFalse,
      );
    });

    test('flowers and seasons match by family', () {
      final validator = MoveValidator();
      final board = BoardModel(
        rows: 4,
        columns: 8,
        tiles: const [
          TileModel(id: 'f1', symbol: 'F1', row: 0, column: 0, layer: 0),
          TileModel(id: 'f4', symbol: 'F4', row: 0, column: 4, layer: 0),
          TileModel(id: 's1', symbol: 'S1', row: 4, column: 0, layer: 0),
          TileModel(id: 's3', symbol: 'S3', row: 4, column: 4, layer: 0),
        ],
      );

      expect(
        validator.isValidPair(board.tiles[0], board.tiles[1], board),
        isTrue,
      );
      expect(
        validator.isValidPair(board.tiles[2], board.tiles[3], board),
        isTrue,
      );
      expect(
        validator.isValidPair(board.tiles[0], board.tiles[2], board),
        isFalse,
      );
    });
  });
}
