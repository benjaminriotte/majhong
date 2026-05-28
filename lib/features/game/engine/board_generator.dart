import 'dart:math';

import '../models/board_model.dart';
import '../models/tile_model.dart';
import 'move_validator.dart';

class BoardGenerator {
  static const int _minimumInitialFreeTiles = 8;
  static const int _minimumInitialAvailablePairs = 4;
  static const int _minimumSustainedPairs = 2;
  static const int _qualitySimulationSteps = 6;

  BoardGenerator({MoveValidator? validator, Random? random})
    : _validator = validator ?? MoveValidator(),
      _random = random ?? Random();

  final MoveValidator _validator;
  final Random _random;

  static final List<_BoardTemplate> _templates = [
    _templateFromMask('temple_classique', 'Temple classique', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      'XXX.XX.XXX',
      'XX......XX',
      'XX......XX',
    ]),
    _templateFromMask('pagode', 'Pagode', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      '..XX..XX..',
    ]),
    _templateFromMask('torii', 'Torii', [
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '...XXXX...',
      '...XXXX...',
      '...XXXX...',
      '..XX..XX..',
      '..XX..XX..',
      '..XX..XX..',
    ]),
    _templateFromMask('eventail', 'Eventail', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      'XXX.XX.XXX',
      'XX..XX..XX',
      'X...XX...X',
    ]),
    _templateFromMask('couronne', 'Couronne', [
      '..XX..XX..',
      '.XXXXXXXX.',
      'XXX....XXX',
      'XX......XX',
      'XX......XX',
      'XXX....XXX',
      '.XXXXXXXX.',
      '..XX..XX..',
    ]),
    _templateFromMask('pont_imperial', 'Pont imperial', [
      'XX......XX',
      'XXX....XXX',
      'XXXX..XXXX',
      '..XXXXXX..',
      '..XXXXXX..',
      'XXXX..XXXX',
      'XXX....XXX',
      'XX......XX',
    ]),
    _templateFromMask('forteresse', 'Forteresse', [
      'XX......XX',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      'XXX....XXX',
      'XXX....XXX',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      'XX......XX',
    ]),
    _templateFromMask('sanctuaire', 'Sanctuaire', [
      '....XX....',
      '...XXXX...',
      '..XX..XX..',
      '.XXXXXXXX.',
      'XXXX..XXXX',
      '..XX..XX..',
      '..XX..XX..',
      '.XX....XX.',
    ]),
    _templateFromMask('terrasse', 'Terrasse', [
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      '..XXXXXX..',
      '..XXXXXX..',
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '..XXXXXX..',
    ]),
    _templateFromMask('pavillon', 'Pavillon', [
      '...XXXX...',
      '..XXXXXX..',
      '.XX.XX.XX.',
      'XXXXXXXXXX',
      '..XXXXXX..',
      '..XX..XX..',
      '.XX....XX.',
      'XX......XX',
    ]),
    _templateFromMask('etoile', 'Etoile', [
      '....XX....',
      '....XX....',
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '...XXXX...',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      '....XX....',
    ]),
    _templateFromMask('croix', 'Croix', [
      '...XXXX...',
      '...XXXX...',
      '...XXXX...',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      '...XXXX...',
      '...XXXX...',
      '...XXXX...',
    ]),
    _templateFromMask('coeur', 'Coeur', [
      '.XX....XX.',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '..XXXXXX..',
      '...XXXX...',
      '....XX....',
      '....XX....',
    ]),
    _templateFromMask('losange', 'Losange', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      '.XXXXXXXX.',
      '..XXXXXX..',
      '...XXXX...',
      '....XX....',
    ]),
    _templateFromMask('cercle', 'Cercle', [
      '..XXXXXX..',
      '.XX....XX.',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      '.XX....XX.',
      '..XXXXXX..',
    ]),
    _templateFromMask('triangle', 'Triangle', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      'XX......XX',
    ]),
    _templateFromMask('eclair', 'Eclair', [
      '....XXXX..',
      '...XXXX...',
      '..XXXX....',
      '.XXXX.....',
      '...XXXX...',
      '....XXXX..',
      '...XXXX...',
      '..XXXX....',
    ]),
    _templateFromMask('lune', 'Lune', [
      '...XXXX...',
      '..XXXXXX..',
      '.XXXX.....',
      '.XXXX.....',
      '.XXXX.....',
      '.XXXX.....',
      '..XXXXXX..',
      '...XXXX...',
    ]),
    _templateFromMask('soleil', 'Soleil', [
      '...XX.XX..',
      '..XXXXXX..',
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      '..XXXXXX..',
      '..XX.XX...',
    ]),
    _templateFromMask('spirale', 'Spirale', [
      '.XXXXXXXX.',
      '.XX....XX.',
      '.XX.XXXX..',
      '.XX.XX....',
      '.XX.XXXX..',
      '.XX....XX.',
      '.XXXXXXXX.',
      '....XXXX..',
    ]),
    _templateFromMask('feuille', 'Feuille', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      '.XXXXXXXX.',
      '..XXXXXX..',
      '...XXXX...',
      '....XX....',
    ]),
    _templateFromMask('fleur', 'Fleur', [
      '..XX..XX..',
      '.XXXXXXXX.',
      '..XXXXXX..',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      '..XXXXXX..',
      '.XXXXXXXX.',
      '..XX..XX..',
    ]),
    _templateFromMask('lotus', 'Lotus', [
      '...XXXX...',
      '..XXXXXX..',
      '.XX.XX.XX.',
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '..XXXXXX..',
      '.XX....XX.',
      'XX......XX',
    ]),
    _templateFromMask('bambou', 'Bambou', [
      '...XXXX...',
      '...XXXX...',
      '..XXXXXX..',
      '..XXXXXX..',
      '...XXXX...',
      '..XXXXXX..',
      '..XXXXXX..',
      '...XXXX...',
    ]),
    _templateFromMask('montagne', 'Montagne', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      'XXX.XX.XXX',
      'XX..XX..XX',
      'XX......XX',
    ]),
    _templateFromMask('vague', 'Vague', [
      '..XXXX....',
      '.XXXXXX...',
      'XXXX.XXXX.',
      '.XXXXXXXXX',
      '...XXXXXXX',
      '....XXXXXX',
      '..XXXX.XXX',
      '.XXXXXXXX.',
    ]),
    _templateFromMask('nuage', 'Nuage', [
      '...XXXX...',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '..XXXXXX..',
      '...XXXX...',
      '..XXXXXX..',
    ]),
    _templateFromMask('arbre', 'Arbre', [
      '..XXXXXX..',
      '.XXXXXXXX.',
      '.XXXXXXXX.',
      '..XXXXXX..',
      '...XXXX...',
      '...XXXX...',
      '..XXXXXX..',
      '..XXXXXX..',
    ]),
    _templateFromMask('petale', 'Petale', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '..XXXXXX..',
      '...XXXX...',
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
    ]),
    _templateFromMask('graine', 'Graine', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '..XXXXXX..',
      '..XXXXXX..',
      '...XXXX...',
      '....XX....',
      '....XX....',
    ]),
    _templateFromMask('porte', 'Porte', [
      'XXXXXXXXXX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XXXXXXXXXX',
    ]),
    _templateFromMask('palais', 'Palais', [
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      'XXX....XXX',
      'XXX....XXX',
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '..XXXXXX..',
    ]),
    _templateFromMask('arche', 'Arche', [
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXX....XXX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
    ]),
    _templateFromMask('jardin', 'Jardin', [
      'XXXXXXXXXX',
      'XX......XX',
      'XX.XXXX.XX',
      'XX.XXXX.XX',
      'XX.XXXX.XX',
      'XX.XXXX.XX',
      'XX......XX',
      'XXXXXXXXXX',
    ]),
    _templateFromMask('escalier', 'Escalier', [
      'XX........',
      'XXXX......',
      'XXXXXX....',
      'XXXXXXXX..',
      '..XXXXXXXX',
      '....XXXXXX',
      '......XXXX',
      '........XX',
    ]),
    _templateFromMask('galerie', 'Galerie', [
      'XXXXXXXXXX',
      'XX......XX',
      'XXXXXXXXXX',
      'XX......XX',
      'XX......XX',
      'XXXXXXXXXX',
      'XX......XX',
      'XXXXXXXXXX',
    ]),
    _templateFromMask('tour_double', 'Tour double', [
      'XX......XX',
      'XXXX..XXXX',
      'XXXX..XXXX',
      'XXXX..XXXX',
      'XXXX..XXXX',
      'XXXX..XXXX',
      'XXXX..XXXX',
      'XX......XX',
    ]),
    _templateFromMask('cour_interieure', 'Cour interieure', [
      'XXXXXXXXXX',
      'XXXXXXXXXX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XX......XX',
      'XXXXXXXXXX',
      'XXXXXXXXXX',
    ]),
    _templateFromMask('toiture', 'Toiture', [
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      '..XXXXXX..',
      '...XXXX...',
      '..XX..XX..',
      '.XX....XX.',
    ]),
    _templateFromMask('hall', 'Hall central', [
      '..XXXXXX..',
      '.XXXXXXXX.',
      'XX......XX',
      'XX.XXXX.XX',
      'XX.XXXX.XX',
      'XX......XX',
      '.XXXXXXXX.',
      '..XXXXXX..',
    ]),
    _templateFromMask('dragon', 'Dragon', [
      'XXXXXXXX..',
      '..XXXXXXXX',
      'XXXXXX....',
      '....XXXXXX',
      '..XXXXXXXX',
      'XXXXXXXX..',
      '....XXXX..',
      '..XXXX....',
    ]),
    _templateFromMask('phenix', 'Phenix', [
      'XX......XX',
      '.XX....XX.',
      '..XXXXXX..',
      'XXXXXXXXXX',
      '.XXXXXXXX.',
      '..XXXXXX..',
      '.XX.XX.XX.',
      'XX......XX',
    ]),
    _templateFromMask('tigre', 'Tigre', [
      'XXXXXXXXXX',
      '.XX.XX.XX.',
      '..XXXXXX..',
      'XXXXXXXXXX',
      '..XXXXXX..',
      '.XX.XX.XX.',
      'XX......XX',
      'XX......XX',
    ]),
    _templateFromMask('serpent', 'Serpent', [
      '.XXXXXXX..',
      'XX.....XX.',
      '......XXXX',
      '...XXXX...',
      'XXXX......',
      '.XX.....XX',
      '..XXXXXXX.',
      '....XXXX..',
    ]),
    _templateFromMask('masque', 'Masque', [
      '.XXXXXXXX.',
      'XXXXXXXXXX',
      'XXX.XX.XXX',
      'XX......XX',
      'XX.XXXX.XX',
      'XX......XX',
      '.XX....XX.',
      '..XXXXXX..',
    ]),
    _templateFromMask('flamme', 'Flamme', [
      '....XX....',
      '...XXXX...',
      '..XXXXXX..',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      '.XXXXXXXX.',
      '..XXXXXX..',
    ]),
    _templateFromMask('sceau', 'Sceau', [
      'XXXXXXXXXX',
      'XX......XX',
      'XX.XXXX.XX',
      'XX.X..X.XX',
      'XX.X..X.XX',
      'XX.XXXX.XX',
      'XX......XX',
      'XXXXXXXXXX',
    ]),
    _templateFromMask('relique', 'Relique', [
      '...XXXX...',
      '..XXXXXX..',
      '..XXXXXX..',
      '...XXXX...',
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      '..XXXXXX..',
    ]),
    _templateFromMask('totem', 'Totem', [
      '..XXXXXX..',
      '..XXXXXX..',
      '...XXXX...',
      '..XXXXXX..',
      '..XXXXXX..',
      '...XXXX...',
      '..XXXXXX..',
      '..XXXXXX..',
    ]),
    _templateFromMask('orbe', 'Orbe', [
      '...XXXX...',
      '..XXXXXX..',
      '.XXXXXXXX.',
      '.XXXXXXXX.',
      '.XXXXXXXX.',
      '.XXXXXXXX.',
      '..XXXXXX..',
      '...XXXX...',
    ]),
    _templateFromMask('letter_a', 'Letter A', [
      '..XXXX..',
      '.XX..XX.',
      'XX....XX',
      'XX....XX',
      '.XXXXXX.',
      'XX....XX',
      'XX....XX',
      'XX....XX',
    ]),
    _templateFromMask('letter_b', 'Letter B', [
      'XXXXX...',
      'XX...XX.',
      'XX...XX.',
      'XXXXX...',
      'XX...XX.',
      'XX...XX.',
      'XX...XX.',
      'XXXXX...',
    ]),
    _templateFromMask('letter_c', 'Letter C', [
      'XXXXXXXX',
      'XX....XX',
      'XX......',
      'XX......',
      'XX......',
      'XX......',
      'XX....XX',
      'XXXXXXXX',
    ]),
    _templateFromMask('letter_d', 'Letter D', [
      'XXXXX...',
      'XX...XX.',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX...XX.',
      'XXXXX...',
    ]),
    _templateFromMask('letter_e', 'Letter E', [
      'XXXXXXXX',
      'XX......',
      'XX......',
      'XXXXXX..',
      'XX......',
      'XX......',
      'XX......',
      'XXXXXXXX',
    ]),
    _templateFromMask('letter_f', 'Letter F', [
      'XXXXXXXX',
      'XX......',
      'XX......',
      'XXXXXXXX',
      'XXXX....',
      'XX......',
      'XX......',
      'XX......',
    ]),
    _templateFromMask('letter_g', 'Letter G', [
      '..XXXXX.',
      '.XX...XX',
      'XX......',
      'XX......',
      'XX..XXXX',
      'XX....XX',
      '.XX...XX',
      '..XXXXX.',
    ]),
    _templateFromMask('letter_h', 'Letter H', [
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX..XX..',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
    ]),
    _templateFromMask('letter_i', 'Letter I', [
      'XXXXXXXX',
      '...XX...',
      '...XX...',
      '.XX..XX.',
      '..XXXX..',
      '...XX...',
      '...XX...',
      'XXXXXXXX',
    ]),
    _templateFromMask('letter_j', 'Letter J', [
      'XXXXXXXX',
      '....XX..',
      '....XX..',
      '....XX..',
      '....XX..',
      'XX..XX..',
      'XX..XX..',
      '.XXXXXX.',
    ]),
    _templateFromMask('letter_k', 'Letter K', [
      'XX...XX.',
      'XX..XX..',
      'XX.XX...',
      'XXXX....',
      'XX.XX...',
      'XX..XX..',
      'XX...XX.',
      'XX....XX',
    ]),
    _templateFromMask('letter_l', 'Letter L', [
      'XX......',
      'XX......',
      'XX......',
      'XX......',
      'XX......',
      'XXXXXX..',
      'XXXXXX..',
      'XXXXXXXX',
    ]),
    _templateFromMask('letter_m', 'Letter M', [
      'XX....XX',
      'XXX..XXX',
      'XX.XX.XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      '.X....X.',
    ]),
    _templateFromMask('letter_n', 'Letter N', [
      'XX....XX',
      'XXX...XX',
      'XXX...XX',
      'XX.X..XX',
      'XX..X.XX',
      'XX...XXX',
      'XX....XX',
      '.X....X.',
    ]),
    _templateFromMask('letter_o', 'Letter O', [
      '..XXXX..',
      '.XX..XX.',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      '.XX..XX.',
      '..XXXX..',
    ]),
    _templateFromMask('letter_p', 'Letter P', [
      'XXXXXXXX',
      'XX....XX',
      'XX....XX',
      'XXXXXXXX',
      'XX......',
      'XX......',
      'XX......',
      'XX......',
    ]),
    _templateFromMask('letter_q', 'Letter Q', [
      '..XXXX..',
      '.XX..XX.',
      'XX....XX',
      'XX....XX',
      'XX..X.XX',
      'XX...XX.',
      '.XX..XXX',
      '..XXXXX.',
    ]),
    _templateFromMask('letter_r', 'Letter R', [
      'XXXXX...',
      'XX...XX.',
      'XX...XX.',
      'XXXXX...',
      'XX.XX...',
      'XX..XX..',
      'XX...XX.',
      'XX....XX',
    ]),
    _templateFromMask('letter_s', 'Letter S', [
      '.XXXXXX.',
      'XX....XX',
      'XX......',
      '.XXXXX..',
      '.....XX.',
      '......XX',
      'XX....XX',
      '.XXXXXX.',
    ]),
    _templateFromMask('letter_t', 'Letter T', [
      'XXXXXXXX',
      '..XXXX..',
      '..XXXX..',
      '...XX...',
      '...XX...',
      '...XX...',
      '.XX..XX.',
      '.XX..XX.',
    ]),
    _templateFromMask('letter_u', 'Letter U', [
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      '.XX..XX.',
      '..XXXX..',
    ]),
    _templateFromMask('letter_v', 'Letter V', [
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      '.XX..XX.',
      '.XX..XX.',
      '..XXXX..',
      '...XX...',
    ]),
    _templateFromMask('letter_w', 'Letter W', [
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX....XX',
      'XX.XX.XX',
      'XXX..XXX',
      '.X....X.',
    ]),
    _templateFromMask('letter_x', 'Letter X', [
      'XX....XX',
      '.XX..XX.',
      '..XXXX..',
      '...XX...',
      '..XXXX..',
      '.XX..XX.',
      'XX....XX',
      'XX....XX',
    ]),
    _templateFromMask('letter_y', 'Letter Y', [
      'XX....XX',
      '.XX..XX.',
      '.XXXXXX.',
      '.XX..XX.',
      '...XX...',
      '...XX...',
      '..XXXX..',
      '..XXXX..',
    ]),
    _templateFromMask('letter_z', 'Letter Z', [
      'XXXXXXXX',
      '.....XX.',
      '...XXXX.',
      '...XX...',
      '..XX....',
      '.XX.....',
      'XX......',
      'XXXXXXXX',
    ]),
  ];

  static List<BoardPreviewCell> previewCellsForTemplates(
    List<String> templateIds,
  ) {
    final templates = templateIds.isEmpty
        ? _templates.take(1).toList(growable: false)
        : templateIds
              .map(_resolveTemplate)
              .whereType<_BoardTemplate>()
              .toList(growable: false);
    if (templates.isEmpty) {
      return const <BoardPreviewCell>[];
    }

    final source = templates.first;
    final slots = _slotsForTemplate(source, random: Random(0), preview: true);
    return slots
        .map(
          (slot) => BoardPreviewCell(
            row: slot.row,
            column: slot.column,
            layer: slot.layer,
          ),
        )
        .toList(growable: false);
  }

  static int previewTileCountForTemplates(List<String> templateIds) {
    final templates = templateIds.isEmpty
        ? _templates.take(1).toList(growable: false)
        : templateIds
              .map(_resolveTemplate)
              .whereType<_BoardTemplate>()
              .toList(growable: false);
    if (templates.isEmpty) {
      return 0;
    }

    return _slotsForTemplate(
      templates.first,
      random: Random(0),
      preview: true,
    ).length;
  }

  BoardModel generate({
    required int rows,
    required int columns,
    required double nearMissIntensity,
    List<String> templateIds = const <String>[],
  }) {
    final preferredTemplates = templateIds.isEmpty
        ? _templates
        : templateIds
              .map(_resolveTemplate)
              .whereType<_BoardTemplate>()
              .toList(growable: false);
    final templates = preferredTemplates.isEmpty
        ? _templates
        : preferredTemplates;

    final qualityTargets = <_BoardQualityTarget?>[
      const _BoardQualityTarget(
        minimumInitialFreeTiles: _minimumInitialFreeTiles,
        minimumInitialAvailablePairs: _minimumInitialAvailablePairs,
        minimumSustainedPairs: _minimumSustainedPairs,
        simulationSteps: _qualitySimulationSteps,
      ),
      const _BoardQualityTarget(
        minimumInitialFreeTiles: 6,
        minimumInitialAvailablePairs: 3,
        minimumSustainedPairs: 2,
        simulationSteps: 4,
      ),
      const _BoardQualityTarget(
        minimumInitialFreeTiles: 4,
        minimumInitialAvailablePairs: 2,
        minimumSustainedPairs: 1,
        simulationSteps: 2,
      ),
      null,
    ];

    for (final qualityTarget in qualityTargets) {
      for (
        var attempt = 0;
        attempt < max(12, templates.length * 4);
        attempt++
      ) {
        final template = templates[_random.nextInt(templates.length)];
        final slots = _slotsForTemplate(template, random: _random);
        final board = _tryGenerateBoard(
          template: template,
          slots: slots,
          nearMissIntensity: nearMissIntensity,
          qualityTarget: qualityTarget,
        );
        if (board != null) {
          return board;
        }
      }
    }

    throw StateError('Board generation failed after multiple attempts.');
  }

  BoardModel? _tryGenerateBoard({
    required _BoardTemplate template,
    required List<_BoardSlot> slots,
    required double nearMissIntensity,
    required _BoardQualityTarget? qualityTarget,
  }) {
    if (slots.length.isOdd) {
      return null;
    }

    final active = slots.toList(growable: true);
    final pairs = <List<_BoardSlot>>[];

    while (active.isNotEmpty) {
      final board = BoardModel(
        rows: template.rows,
        columns: template.columns,
        tiles: [
          for (var index = 0; index < active.length; index++)
            TileModel(
              id: 'tmp_$index',
              symbol: 'TMP',
              row: active[index].row,
              column: active[index].column,
              layer: active[index].layer,
            ),
        ],
      );

      final freeTiles = board.activeTiles
          .where((tile) => _validator.isTileFree(tile, board))
          .toList();

      if (freeTiles.length < 2) {
        return null;
      }

      freeTiles.sort((a, b) {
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

      final left = freeTiles.first;
      final right = _random.nextDouble() < nearMissIntensity
          ? freeTiles.last
          : freeTiles[min(1, freeTiles.length - 1)];

      final chosenRight = left.id == right.id
          ? freeTiles.firstWhere((tile) => tile.id != left.id)
          : right;

      pairs.add([
        _BoardSlot(row: left.row, column: left.column, layer: left.layer),
        _BoardSlot(
          row: chosenRight.row,
          column: chosenRight.column,
          layer: chosenRight.layer,
        ),
      ]);

      active.removeWhere(
        (entry) =>
            (entry.row == left.row &&
                entry.column == left.column &&
                entry.layer == left.layer) ||
            (entry.row == chosenRight.row &&
                entry.column == chosenRight.column &&
                entry.layer == chosenRight.layer),
      );
    }

    final pairFaces = _buildStandardPairs()..shuffle(_random);

    final tiles = <TileModel>[];
    for (var i = 0; i < pairs.length; i++) {
      final pairFace = pairFaces[i];
      final pair = pairs[i];
      tiles.add(
        TileModel(
          id: 'tile_${i}_a',
          symbol: pairFace.left,
          row: pair[0].row,
          column: pair[0].column,
          layer: pair[0].layer,
        ),
      );
      tiles.add(
        TileModel(
          id: 'tile_${i}_b',
          symbol: pairFace.right,
          row: pair[1].row,
          column: pair[1].column,
          layer: pair[1].layer,
        ),
      );
    }

    final generatedBoard = BoardModel(
      rows: template.rows,
      columns: template.columns,
      tiles: tiles,
    );

    return _meetsBoardQuality(generatedBoard, qualityTarget: qualityTarget)
        ? generatedBoard
        : null;
  }

  List<_TilePairFace> _buildStandardPairs() {
    final pairs = <_TilePairFace>[];

    for (final suit in ['B', 'D', 'C']) {
      for (var rank = 1; rank <= 9; rank++) {
        final code = '$suit$rank';
        pairs.add(_TilePairFace(left: code, right: code));
        pairs.add(_TilePairFace(left: code, right: code));
      }
    }

    for (final code in ['WE', 'WS', 'WW', 'WN', 'DR', 'DG', 'DW']) {
      pairs.add(_TilePairFace(left: code, right: code));
      pairs.add(_TilePairFace(left: code, right: code));
    }

    pairs.add(const _TilePairFace(left: 'F1', right: 'F2'));
    pairs.add(const _TilePairFace(left: 'F3', right: 'F4'));
    pairs.add(const _TilePairFace(left: 'S1', right: 'S2'));
    pairs.add(const _TilePairFace(left: 'S3', right: 'S4'));

    return pairs;
  }

  BoardModel shuffle(BoardModel board) {
    final symbols = board.activeTiles
        .map((tile) => tile.symbol)
        .toList(growable: true);

    BoardModel candidate = board;
    for (var attempt = 0; attempt < 16; attempt++) {
      symbols.shuffle(_random);
      var symbolIndex = 0;
      final shuffledTiles = board.tiles
          .map((tile) {
            if (tile.isRemoved) {
              return tile;
            }
            final nextSymbol = symbols[symbolIndex];
            symbolIndex++;
            return tile.copyWith(symbol: nextSymbol);
          })
          .toList(growable: false);
      candidate = board.copyWith(tiles: shuffledTiles);
      if (_validator.availablePairs(candidate).isNotEmpty) {
        return candidate;
      }
    }
    return candidate;
  }

  bool _meetsBoardQuality(
    BoardModel board, {
    required _BoardQualityTarget? qualityTarget,
  }) {
    if (qualityTarget == null) {
      return true;
    }

    final initialFreeTiles = board.activeTiles
        .where((tile) => _validator.isTileFree(tile, board))
        .length;
    final initialPairs = _validator.availablePairs(board);

    if (initialFreeTiles < qualityTarget.minimumInitialFreeTiles ||
        initialPairs.length < qualityTarget.minimumInitialAvailablePairs) {
      return false;
    }

    var simulated = board;
    final maxSteps = min(
      qualityTarget.simulationSteps,
      simulated.activeTiles.length ~/ 2,
    );
    for (var step = 0; step < maxSteps; step++) {
      final availablePairs = _validator.availablePairs(simulated);
      if (availablePairs.length < qualityTarget.minimumSustainedPairs) {
        return false;
      }

      final chosenPair = _selectBestPairForQuality(simulated, availablePairs);
      simulated = _removePair(simulated, chosenPair[0], chosenPair[1]);
    }

    return true;
  }

  List<TileModel> _selectBestPairForQuality(
    BoardModel board,
    List<List<TileModel>> availablePairs,
  ) {
    List<TileModel>? bestPair;
    var bestScore = -1;

    for (final pair in availablePairs) {
      final simulated = _removePair(board, pair[0], pair[1]);
      final futurePairs = _validator.availablePairs(simulated).length;
      final futureFreeTiles = simulated.activeTiles
          .where((tile) => _validator.isTileFree(tile, simulated))
          .length;
      final score = (futurePairs * 10) + futureFreeTiles;

      if (score > bestScore) {
        bestScore = score;
        bestPair = pair;
      }
    }

    return bestPair ?? availablePairs.first;
  }

  BoardModel _removePair(BoardModel board, TileModel a, TileModel b) {
    final updatedTiles = board.tiles
        .map(
          (tile) => tile.id == a.id || tile.id == b.id
              ? tile.copyWith(isRemoved: true)
              : tile,
        )
        .toList(growable: false);
    return board.copyWith(tiles: updatedTiles);
  }

  static List<_BoardSlot> _slotsForTemplate(
    _BoardTemplate template, {
    required Random random,
    bool preview = false,
  }) {
    final reliefProfile = preview
        ? template.reliefProfiles.first
        : template.reliefProfiles[random.nextInt(
            template.reliefProfiles.length,
          )];
    final slots = _slotsFromMask(
      template.baseMask,
      rows: template.rows,
      columns: template.columns,
      reliefProfile: reliefProfile,
      random: random,
      preview: preview,
    );
    return slots.length.isOdd ? slots.sublist(0, slots.length - 1) : slots;
  }

  static _BoardTemplate _templateFromMask(
    String id,
    String name,
    List<String> baseMask,
  ) {
    final maxWidth = baseMask.fold<int>(
      0,
      (value, row) => max(value, row.length),
    );
    final rows = max(2, baseMask.length * 2);
    final columns = max(2, maxWidth * 2);

    return _BoardTemplate(
      id: id,
      name: name,
      rows: rows,
      columns: columns,
      baseMask: baseMask,
      reliefProfiles: _reliefProfilesForTemplate(id),
    );
  }

  static _BoardTemplate? _resolveTemplate(String templateId) {
    for (final template in _templates) {
      if (template.id == templateId) {
        return template;
      }
    }

    final separatorIndex = templateId.lastIndexOf('@');
    if (separatorIndex <= 0 || separatorIndex >= templateId.length - 1) {
      return null;
    }

    final variantId = templateId.substring(0, separatorIndex);
    final baseId = templateId.substring(separatorIndex + 1);
    _BoardTemplate? baseTemplate;
    for (final template in _templates) {
      if (template.id == baseId) {
        baseTemplate = template;
        break;
      }
    }
    if (baseTemplate == null) {
      return null;
    }

    final variantMask = _deriveVariantMask(
      variantId: variantId,
      baseId: baseId,
      baseMask: baseTemplate.baseMask,
    );
    return _templateFromMask(
      templateId,
      '${baseTemplate.name} ${_variantLabel(variantId)}',
      variantMask,
    );
  }

  static List<String> _deriveVariantMask({
    required String variantId,
    required String baseId,
    required List<String> baseMask,
  }) {
    final height = baseMask.length + 2;
    final width =
        baseMask.fold<int>(0, (value, row) => max(value, row.length)) + 2;
    final grid = List<List<bool>>.generate(
      height,
      (_) => List<bool>.filled(width, false),
      growable: false,
    );

    for (var row = 0; row < baseMask.length; row++) {
      final line = baseMask[row];
      for (var column = 0; column < line.length; column++) {
        if (line[column] == 'X') {
          grid[row + 1][column + 1] = true;
        }
      }
    }

    final seed = _stableHash('$variantId|$baseId');
    _addSignatureSpur(
      grid,
      axis: _EdgeAxis.top,
      selector: seed % 7,
      preferOuter: false,
    );
    _addSignatureSpur(
      grid,
      axis: _EdgeAxis.bottom,
      selector: (seed >> 3) % 7,
      preferOuter: false,
    );
    _addSignatureSpur(
      grid,
      axis: _EdgeAxis.left,
      selector: (seed >> 6) % 7,
      preferOuter: true,
    );
    _addSignatureSpur(
      grid,
      axis: _EdgeAxis.right,
      selector: (seed >> 9) % 7,
      preferOuter: true,
    );

    _carveInteriorAccent(
      grid,
      rowSelector: (seed >> 12) % 5,
      columnSelector: (seed >> 15) % 5,
    );
    _carveInteriorAccent(
      grid,
      rowSelector: (seed >> 18) % 5,
      columnSelector: (seed >> 21) % 5,
    );

    _trimCorner(grid, top: (seed & 1) == 0, left: ((seed >> 1) & 1) == 0);
    _trimCorner(
      grid,
      top: ((seed >> 2) & 1) == 0,
      left: ((seed >> 3) & 1) == 1,
    );

    return _maskFromGrid(grid);
  }

  static int _stableHash(String value) {
    var hash = 0x811C9DC5;
    for (final unit in value.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return hash;
  }

  static String _variantLabel(String variantId) {
    final parts = variantId.split('_');
    if (parts.isEmpty) {
      return '';
    }
    return parts.last;
  }

  static void _addSignatureSpur(
    List<List<bool>> grid, {
    required _EdgeAxis axis,
    required int selector,
    required bool preferOuter,
  }) {
    final height = grid.length;
    final width = grid.first.length;
    if (height < 3 || width < 3) {
      return;
    }

    switch (axis) {
      case _EdgeAxis.top:
      case _EdgeAxis.bottom:
        final targetColumn = _bucketCoordinate(width, selector);
        final column = _nearestOccupiedColumn(
          grid,
          targetColumn: targetColumn,
          preferTop: axis == _EdgeAxis.top,
        );
        if (column == null) {
          return;
        }
        if (axis == _EdgeAxis.top) {
          final sourceRow = _topmostOccupiedRow(grid, column);
          if (sourceRow != null && sourceRow > 0) {
            for (var row = 0; row < sourceRow; row++) {
              grid[row][column] = true;
            }
          }
        } else {
          final sourceRow = _bottommostOccupiedRow(grid, column);
          if (sourceRow != null && sourceRow < height - 1) {
            for (var row = sourceRow + 1; row < height; row++) {
              grid[row][column] = true;
            }
          }
        }
      case _EdgeAxis.left:
      case _EdgeAxis.right:
        final targetRow = _bucketCoordinate(height, selector);
        final row = _nearestOccupiedRow(
          grid,
          targetRow: targetRow,
          preferLeft: axis == _EdgeAxis.left,
        );
        if (row == null) {
          return;
        }
        if (axis == _EdgeAxis.left) {
          final sourceColumn = _leftmostOccupiedColumn(grid, row);
          if (sourceColumn != null && sourceColumn > 0) {
            final limit = preferOuter ? 0 : max(0, sourceColumn - 1);
            for (var column = limit; column < sourceColumn; column++) {
              grid[row][column] = true;
            }
          }
        } else {
          final sourceColumn = _rightmostOccupiedColumn(grid, row);
          if (sourceColumn != null && sourceColumn < width - 1) {
            final start = preferOuter
                ? sourceColumn + 1
                : min(width - 1, sourceColumn + 1);
            for (var column = start; column < width; column++) {
              grid[row][column] = true;
            }
          }
        }
    }
  }

  static int _bucketCoordinate(int length, int selector) {
    final interior = max(1, length - 2);
    final bucket = selector % 7;
    final ratio = bucket / 6;
    return 1 + ((interior - 1) * ratio).round();
  }

  static int? _nearestOccupiedColumn(
    List<List<bool>> grid, {
    required int targetColumn,
    required bool preferTop,
  }) {
    final width = grid.first.length;
    final height = grid.length;
    int? bestColumn;
    var bestDistance = 1 << 30;
    for (var column = 0; column < width; column++) {
      final row = preferTop
          ? _topmostOccupiedRow(grid, column)
          : _bottommostOccupiedRow(grid, column);
      if (row == null) {
        continue;
      }
      final distance = (column - targetColumn).abs();
      if (distance < bestDistance) {
        bestDistance = distance;
        bestColumn = column;
      }
    }
    if (bestColumn != null) {
      return bestColumn;
    }
    for (var row = 0; row < height; row++) {
      for (var column = 0; column < width; column++) {
        if (grid[row][column]) {
          return column;
        }
      }
    }
    return null;
  }

  static int? _nearestOccupiedRow(
    List<List<bool>> grid, {
    required int targetRow,
    required bool preferLeft,
  }) {
    final height = grid.length;
    final width = grid.first.length;
    int? bestRow;
    var bestDistance = 1 << 30;
    for (var row = 0; row < height; row++) {
      final column = preferLeft
          ? _leftmostOccupiedColumn(grid, row)
          : _rightmostOccupiedColumn(grid, row);
      if (column == null) {
        continue;
      }
      final distance = (row - targetRow).abs();
      if (distance < bestDistance) {
        bestDistance = distance;
        bestRow = row;
      }
    }
    if (bestRow != null) {
      return bestRow;
    }
    for (var row = 0; row < height; row++) {
      for (var column = 0; column < width; column++) {
        if (grid[row][column]) {
          return row;
        }
      }
    }
    return null;
  }

  static int? _topmostOccupiedRow(List<List<bool>> grid, int column) {
    for (var row = 0; row < grid.length; row++) {
      if (grid[row][column]) {
        return row;
      }
    }
    return null;
  }

  static int? _bottommostOccupiedRow(List<List<bool>> grid, int column) {
    for (var row = grid.length - 1; row >= 0; row--) {
      if (grid[row][column]) {
        return row;
      }
    }
    return null;
  }

  static int? _leftmostOccupiedColumn(List<List<bool>> grid, int row) {
    for (var column = 0; column < grid[row].length; column++) {
      if (grid[row][column]) {
        return column;
      }
    }
    return null;
  }

  static int? _rightmostOccupiedColumn(List<List<bool>> grid, int row) {
    for (var column = grid[row].length - 1; column >= 0; column--) {
      if (grid[row][column]) {
        return column;
      }
    }
    return null;
  }

  static void _carveInteriorAccent(
    List<List<bool>> grid, {
    required int rowSelector,
    required int columnSelector,
  }) {
    final height = grid.length;
    final width = grid.first.length;
    final targetRow = 1 + (((max(1, height - 3)) * (rowSelector / 4)).round());
    final targetColumn =
        1 + (((max(1, width - 3)) * (columnSelector / 4)).round());

    for (var radius = 0; radius < max(height, width); radius++) {
      for (
        var row = max(1, targetRow - radius);
        row <= min(height - 2, targetRow + radius);
        row++
      ) {
        for (
          var column = max(1, targetColumn - radius);
          column <= min(width - 2, targetColumn + radius);
          column++
        ) {
          if (!grid[row][column]) {
            continue;
          }
          final neighbors = _orthogonalNeighborCount(grid, row, column);
          if (neighbors >= 3) {
            grid[row][column] = false;
            return;
          }
        }
      }
    }
  }

  static int _orthogonalNeighborCount(
    List<List<bool>> grid,
    int row,
    int column,
  ) {
    var count = 0;
    for (final (rowOffset, columnOffset) in const [
      (-1, 0),
      (1, 0),
      (0, -1),
      (0, 1),
    ]) {
      final nextRow = row + rowOffset;
      final nextColumn = column + columnOffset;
      if (nextRow < 0 ||
          nextRow >= grid.length ||
          nextColumn < 0 ||
          nextColumn >= grid[nextRow].length) {
        continue;
      }
      if (grid[nextRow][nextColumn]) {
        count++;
      }
    }
    return count;
  }

  static void _trimCorner(
    List<List<bool>> grid, {
    required bool top,
    required bool left,
  }) {
    final row = top ? 1 : grid.length - 2;
    final column = left ? 1 : grid[row].length - 2;
    if (!grid[row][column]) {
      return;
    }
    final neighbors = _orthogonalNeighborCount(grid, row, column);
    if (neighbors >= 2) {
      grid[row][column] = false;
    }
  }

  static List<String> _maskFromGrid(List<List<bool>> grid) {
    var top = 0;
    var bottom = grid.length - 1;
    while (top < grid.length && !grid[top].contains(true)) {
      top++;
    }
    while (bottom >= 0 && !grid[bottom].contains(true)) {
      bottom--;
    }

    var left = grid.first.length - 1;
    var right = 0;
    for (var row = top; row <= bottom; row++) {
      for (var column = 0; column < grid[row].length; column++) {
        if (!grid[row][column]) {
          continue;
        }
        left = min(left, column);
        right = max(right, column);
      }
    }

    if (top > bottom || left > right) {
      return const <String>['XX', 'XX'];
    }

    return [
      for (var row = top; row <= bottom; row++)
        String.fromCharCodes([
          for (var column = left; column <= right; column++)
            grid[row][column] ? 88 : 46,
        ]),
    ];
  }

  static List<_BoardSlot> _slotsFromMask(
    List<String> baseMask, {
    required int rows,
    required int columns,
    required _ReliefProfile reliefProfile,
    required Random random,
    required bool preview,
  }) {
    final cells = <_MaskCell>[];
    final occupied = <String>{};
    final supportCounts = <String, int>{};
    final orthogonalOpenSides = <String, int>{};

    final height = baseMask.length;
    final width = baseMask.fold<int>(0, (value, row) => max(value, row.length));

    for (var row = 0; row < height; row++) {
      final line = baseMask[row];
      for (var column = 0; column < line.length; column++) {
        if (line[column] != 'X') {
          continue;
        }
        final cell = _MaskCell(row: row, column: column);
        cells.add(cell);
        occupied.add(cell.key);
      }
    }

    if (cells.isEmpty) {
      return const <_BoardSlot>[];
    }

    double centerRow = 0;
    double centerColumn = 0;
    for (final cell in cells) {
      centerRow += cell.row;
      centerColumn += cell.column;
    }
    centerRow /= cells.length;
    centerColumn /= cells.length;

    var maxDistance = 0.0;
    for (final cell in cells) {
      var support = 0;
      for (var rowOffset = -1; rowOffset <= 1; rowOffset++) {
        for (var columnOffset = -1; columnOffset <= 1; columnOffset++) {
          if (occupied.contains(
            '${cell.row + rowOffset}:${cell.column + columnOffset}',
          )) {
            support++;
          }
        }
      }
      supportCounts[cell.key] = support;

      var openSides = 0;
      for (final offset in const [
        _MaskCell(row: -1, column: 0),
        _MaskCell(row: 1, column: 0),
        _MaskCell(row: 0, column: -1),
        _MaskCell(row: 0, column: 1),
      ]) {
        if (!occupied.contains(
          '${cell.row + offset.row}:${cell.column + offset.column}',
        )) {
          openSides++;
        }
      }
      orthogonalOpenSides[cell.key] = openSides;

      final distance = sqrt(
        pow(cell.row - centerRow, 2) + pow(cell.column - centerColumn, 2),
      );
      if (distance > maxDistance) {
        maxDistance = distance;
      }
    }

    final jitter = preview ? 0.0 : 0.12;
    final metrics = cells
        .map(
          (cell) => _CellMetrics(
            cell: cell,
            support: supportCounts[cell.key] ?? 1,
            openSides: orthogonalOpenSides[cell.key] ?? 4,
            centrality: maxDistance == 0
                ? 1
                : 1 -
                      (sqrt(
                            pow(cell.row - centerRow, 2) +
                                pow(cell.column - centerColumn, 2),
                          ) /
                          maxDistance),
            hotspot: _hotspotScore(
              reliefProfile,
              cell: cell,
              width: width,
              height: height,
            ),
            randomJitter: preview
                ? 0
                : ((random.nextDouble() * 2) - 1) * jitter,
          ),
        )
        .toList(growable: false);

    final layer1Budget = _budgetFor(reliefProfile, cells.length, layer: 1);
    final layer2Budget = _budgetFor(reliefProfile, cells.length, layer: 2);
    final layer3Budget = _budgetFor(reliefProfile, cells.length, layer: 3);

    final layer1 = _selectLayerCells(
      metrics,
      count: layer1Budget,
      minSupport: 4,
      maxOpenSides: 2,
      score: (entry) => entry.layer1Score,
    );
    final layer2 = _selectLayerCells(
      metrics.where((entry) => layer1.contains(entry.cell.key)).toList(),
      count: layer2Budget,
      minSupport: 5,
      maxOpenSides: 1,
      score: (entry) => entry.layer2Score,
    );
    final layer3 = _selectLayerCells(
      metrics.where((entry) => layer2.contains(entry.cell.key)).toList(),
      count: layer3Budget,
      minSupport: 6,
      maxOpenSides: 1,
      score: (entry) => entry.layer3Score,
    );

    final slots = <_BoardSlot>[
      for (final cell in cells)
        _BoardSlot(row: cell.row * 2, column: cell.column * 2, layer: 0),
      for (final cell in cells)
        if (layer1.contains(cell.key)) _layerSlot(cell, layer: 1),
      for (final cell in cells)
        if (layer2.contains(cell.key)) _layerSlot(cell, layer: 2),
      for (final cell in cells)
        if (layer3.contains(cell.key)) _layerSlot(cell, layer: 3),
    ];

    return slots;
  }

  static _BoardSlot _layerSlot(_MaskCell cell, {required int layer}) {
    final row = cell.row * 2;
    final column = cell.column * 2;
    final (rowOffset, columnOffset) = switch (layer % 4) {
      1 => (1, 1),
      2 => (-1, 1),
      3 => (1, -1),
      _ => (-1, -1),
    };
    return _BoardSlot(
      row: row + rowOffset,
      column: column + columnOffset,
      layer: layer,
    );
  }

  static Set<String> _selectLayerCells(
    List<_CellMetrics> entries, {
    required int count,
    required int minSupport,
    required int maxOpenSides,
    required double Function(_CellMetrics entry) score,
  }) {
    if (count <= 0 || entries.isEmpty) {
      return const <String>{};
    }

    final candidates =
        entries
            .where(
              (entry) =>
                  entry.support >= minSupport &&
                  entry.openSides <= maxOpenSides,
            )
            .toList(growable: false)
          ..sort((left, right) => score(right).compareTo(score(left)));

    return candidates
        .take(min(count, candidates.length))
        .map((entry) => entry.cell.key)
        .toSet();
  }

  static double _hotspotScore(
    _ReliefProfile profile, {
    required _MaskCell cell,
    required int width,
    required int height,
  }) {
    final normalizedX = width <= 1 ? 0.5 : cell.column / (width - 1);
    final normalizedY = height <= 1 ? 0.5 : cell.row / (height - 1);
    switch (profile) {
      case _ReliefProfile.centralPeak:
        return _spot(normalizedX, normalizedY, 0.5, 0.42, 0.34, 0.28);
      case _ReliefProfile.twinTowers:
        return max(
          _spot(normalizedX, normalizedY, 0.3, 0.36, 0.24, 0.28),
          _spot(normalizedX, normalizedY, 0.7, 0.36, 0.24, 0.28),
        );
      case _ReliefProfile.terraced:
        return max(
          _spot(normalizedX, normalizedY, 0.38, 0.32, 0.22, 0.24),
          _spot(normalizedX, normalizedY, 0.62, 0.56, 0.24, 0.26),
        );
      case _ReliefProfile.bridge:
        return max(
          _spot(normalizedX, normalizedY, 0.5, 0.4, 0.36, 0.18),
          _spot(normalizedX, normalizedY, 0.5, 0.58, 0.22, 0.18),
        );
      case _ReliefProfile.crown:
        return max(
          _spot(normalizedX, normalizedY, 0.28, 0.34, 0.18, 0.2),
          max(
            _spot(normalizedX, normalizedY, 0.5, 0.24, 0.18, 0.18),
            _spot(normalizedX, normalizedY, 0.72, 0.34, 0.18, 0.2),
          ),
        );
    }
  }

  static double _spot(
    double x,
    double y,
    double centerX,
    double centerY,
    double spreadX,
    double spreadY,
  ) {
    final dx = (x - centerX) / spreadX;
    final dy = (y - centerY) / spreadY;
    return max(0, 1 - sqrt((dx * dx) + (dy * dy)));
  }

  static int _budgetFor(
    _ReliefProfile profile,
    int cellCount, {
    required int layer,
  }) {
    final factor = switch ((profile, layer)) {
      (_ReliefProfile.centralPeak, 1) => 0.2,
      (_ReliefProfile.centralPeak, 2) => 0.08,
      (_ReliefProfile.centralPeak, 3) => 0.035,
      (_ReliefProfile.twinTowers, 1) => 0.22,
      (_ReliefProfile.twinTowers, 2) => 0.08,
      (_ReliefProfile.twinTowers, 3) => 0.015,
      (_ReliefProfile.terraced, 1) => 0.18,
      (_ReliefProfile.terraced, 2) => 0.06,
      (_ReliefProfile.terraced, 3) => 0.01,
      (_ReliefProfile.bridge, 1) => 0.18,
      (_ReliefProfile.bridge, 2) => 0.05,
      (_ReliefProfile.bridge, 3) => 0.01,
      (_ReliefProfile.crown, 1) => 0.24,
      (_ReliefProfile.crown, 2) => 0.08,
      (_ReliefProfile.crown, 3) => 0.04,
      _ => 0.0,
    };

    final minimum = switch (layer) {
      1 => 3,
      2 => 1,
      3 => 1,
      _ => 0,
    };
    final raw = (cellCount * factor).round();
    return max(minimum, raw);
  }

  static List<_ReliefProfile> _reliefProfilesForTemplate(String id) {
    switch (id) {
      case 'temple_classique':
      case 'pagode':
      case 'forteresse':
      case 'palais':
      case 'hall':
        return const [_ReliefProfile.centralPeak, _ReliefProfile.crown];
      case 'torii':
      case 'porte':
      case 'arche':
      case 'tour_double':
        return const [_ReliefProfile.bridge, _ReliefProfile.twinTowers];
      case 'eventail':
      case 'terrasse':
      case 'escalier':
      case 'vague':
      case 'serpent':
      case 'dragon':
      case 'flamme':
      case 'relique':
        return const [_ReliefProfile.terraced, _ReliefProfile.centralPeak];
      case 'couronne':
      case 'cercle':
      case 'soleil':
      case 'fleur':
      case 'lotus':
      case 'nuage':
      case 'masque':
      case 'orbe':
        return const [_ReliefProfile.crown, _ReliefProfile.centralPeak];
      case 'pont_imperial':
      case 'sanctuaire':
      case 'pavillon':
      case 'etoile':
      case 'croix':
      case 'coeur':
      case 'losange':
      case 'triangle':
      case 'spirale':
      case 'montagne':
      case 'graine':
      case 'toiture':
      case 'sceau':
      case 'totem':
        return const [_ReliefProfile.centralPeak];
      case 'bambou':
      case 'arbre':
        return const [_ReliefProfile.bridge, _ReliefProfile.centralPeak];
      case 'eclair':
      case 'lune':
      case 'feuille':
      case 'petale':
      case 'jardin':
      case 'galerie':
      case 'cour_interieure':
      case 'phenix':
      case 'tigre':
        return const [_ReliefProfile.terraced, _ReliefProfile.crown];
      case 'letter_m':
      case 'letter_w':
        return const [_ReliefProfile.twinTowers, _ReliefProfile.centralPeak];
      case 'letter_h':
      case 'letter_a':
      case 'letter_r':
      case 'letter_p':
        return const [_ReliefProfile.bridge, _ReliefProfile.centralPeak];
      case 'letter_s':
      case 'letter_z':
      case 'letter_k':
      case 'letter_n':
      case 'letter_x':
        return const [_ReliefProfile.terraced, _ReliefProfile.centralPeak];
      case 'letter_o':
      case 'letter_q':
      case 'letter_b':
      case 'letter_d':
      case 'letter_g':
        return const [_ReliefProfile.crown, _ReliefProfile.centralPeak];
      default:
        return const [_ReliefProfile.centralPeak];
    }
  }
}

class _BoardTemplate {
  const _BoardTemplate({
    required this.id,
    required this.name,
    required this.rows,
    required this.columns,
    required this.baseMask,
    required this.reliefProfiles,
  });

  final String id;
  final String name;
  final int rows;
  final int columns;
  final List<String> baseMask;
  final List<_ReliefProfile> reliefProfiles;
}

class _BoardSlot {
  const _BoardSlot({
    required this.row,
    required this.column,
    required this.layer,
  });

  final int row;
  final int column;
  final int layer;
}

class _TilePairFace {
  const _TilePairFace({required this.left, required this.right});

  final String left;
  final String right;
}

class _MaskCell {
  const _MaskCell({required this.row, required this.column});

  final int row;
  final int column;

  String get key => '$row:$column';
}

class _CellMetrics {
  const _CellMetrics({
    required this.cell,
    required this.support,
    required this.openSides,
    required this.centrality,
    required this.hotspot,
    required this.randomJitter,
  });

  final _MaskCell cell;
  final int support;
  final int openSides;
  final double centrality;
  final double hotspot;
  final double randomJitter;

  double get supportWeight => ((support - 1) / 8).clamp(0.0, 1.0);

  double get opennessPenalty => (openSides / 4).clamp(0.0, 1.0);

  double get layer1Score =>
      (supportWeight * 0.42) +
      (centrality * 0.2) +
      (hotspot * 0.34) -
      (opennessPenalty * 0.1) +
      randomJitter;

  double get layer2Score =>
      (supportWeight * 0.44) +
      (centrality * 0.18) +
      (hotspot * 0.4) -
      (opennessPenalty * 0.12) +
      randomJitter;

  double get layer3Score =>
      (supportWeight * 0.5) +
      (centrality * 0.16) +
      (hotspot * 0.42) -
      (opennessPenalty * 0.14) +
      randomJitter;
}

class _BoardQualityTarget {
  const _BoardQualityTarget({
    required this.minimumInitialFreeTiles,
    required this.minimumInitialAvailablePairs,
    required this.minimumSustainedPairs,
    required this.simulationSteps,
  });

  final int minimumInitialFreeTiles;
  final int minimumInitialAvailablePairs;
  final int minimumSustainedPairs;
  final int simulationSteps;
}

enum _ReliefProfile { centralPeak, twinTowers, terraced, bridge, crown }

enum _EdgeAxis { top, bottom, left, right }

class BoardPreviewCell {
  const BoardPreviewCell({
    required this.row,
    required this.column,
    required this.layer,
  });

  final int row;
  final int column;
  final int layer;
}
