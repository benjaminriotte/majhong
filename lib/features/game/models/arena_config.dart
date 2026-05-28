import 'package:flutter/material.dart';

@immutable
class ArenaConfig {
  const ArenaConfig({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.durationSeconds,
    required this.hintsLeft,
    required this.shufflesLeft,
    required this.difficultyMultiplier,
    required this.nearMissBias,
  });

  final String id;
  final String name;
  final String subtitle;
  final int durationSeconds;
  final int hintsLeft;
  final int shufflesLeft;
  final double difficultyMultiplier;
  final double nearMissBias;
}

@immutable
class BoardArenaConfig {
  const BoardArenaConfig({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.templateIds,
  });

  final String id;
  final String name;
  final String subtitle;
  final List<String> templateIds;
}

class ArenaCatalog {
  static const ArenaConfig debutant = ArenaConfig(
    id: 'debutant',
    name: 'Debutant',
    subtitle: '3 s / tuile\n4 indices\n3 melanges',
    durationSeconds: 90,
    hintsLeft: 4,
    shufflesLeft: 3,
    difficultyMultiplier: 0.88,
    nearMissBias: -0.08,
  );

  static const ArenaConfig standard = ArenaConfig(
    id: 'standard',
    name: 'Standard',
    subtitle: '1,5 s / tuile\n2 indices\n2 melanges',
    durationSeconds: 60,
    hintsLeft: 2,
    shufflesLeft: 2,
    difficultyMultiplier: 1.0,
    nearMissBias: 0.0,
  );

  static const ArenaConfig maitre = ArenaConfig(
    id: 'maitre',
    name: 'Maitre',
    subtitle: '0,9 s / tuile\n0 indice\n1 melange',
    durationSeconds: 30,
    hintsLeft: 0,
    shufflesLeft: 1,
    difficultyMultiplier: 1.22,
    nearMissBias: 0.1,
  );

  static const List<ArenaConfig> all = [debutant, standard, maitre];
}

class BoardArenaCatalog {
  static const BoardArenaConfig aleatoire = BoardArenaConfig(
    id: 'aleatoire',
    name: 'Aleatoire',
    subtitle: 'Toutes les arenes',
    templateIds: <String>[],
  );

  static const BoardArenaConfig templeClassique = BoardArenaConfig(
    id: 'temple_classique',
    name: 'Temple',
    subtitle: 'Temple classique',
    templateIds: <String>['temple_classique'],
  );

  static const BoardArenaConfig pagode = BoardArenaConfig(
    id: 'pagode',
    name: 'Pagode',
    subtitle: 'Etages resserres',
    templateIds: <String>['pagode'],
  );

  static const BoardArenaConfig torii = BoardArenaConfig(
    id: 'torii',
    name: 'Torii',
    subtitle: 'Piliers et traverse',
    templateIds: <String>['torii'],
  );

  static const BoardArenaConfig eventail = BoardArenaConfig(
    id: 'eventail',
    name: 'Eventail',
    subtitle: 'Ouverture elegante',
    templateIds: <String>['eventail'],
  );

  static const BoardArenaConfig couronne = BoardArenaConfig(
    id: 'couronne',
    name: 'Couronne',
    subtitle: 'Anneau central',
    templateIds: <String>['couronne'],
  );

  static const BoardArenaConfig pontImperial = BoardArenaConfig(
    id: 'pont_imperial',
    name: 'Pont',
    subtitle: 'Deux masses reliees',
    templateIds: <String>['pont_imperial'],
  );

  static const BoardArenaConfig forteresse = BoardArenaConfig(
    id: 'forteresse',
    name: 'Forteresse',
    subtitle: 'Masse laterale',
    templateIds: <String>['forteresse'],
  );

  static const BoardArenaConfig sanctuaire = BoardArenaConfig(
    id: 'sanctuaire',
    name: 'Sanctuaire',
    subtitle: 'Piliers centraux',
    templateIds: <String>['sanctuaire'],
  );

  static const BoardArenaConfig terrasse = BoardArenaConfig(
    id: 'terrasse',
    name: 'Terrasse',
    subtitle: 'Paliers denses',
    templateIds: <String>['terrasse'],
  );

  static const BoardArenaConfig pavillon = BoardArenaConfig(
    id: 'pavillon',
    name: 'Pavillon',
    subtitle: 'Toit et socle',
    templateIds: <String>['pavillon'],
  );

  static const BoardArenaConfig etoile = BoardArenaConfig(
    id: 'etoile',
    name: 'Etoile',
    subtitle: 'Symbole rayonnant',
    templateIds: <String>['etoile'],
  );

  static const BoardArenaConfig croix = BoardArenaConfig(
    id: 'croix',
    name: 'Croix',
    subtitle: 'Croisement dense',
    templateIds: <String>['croix'],
  );

  static const BoardArenaConfig coeur = BoardArenaConfig(
    id: 'coeur',
    name: 'Coeur',
    subtitle: 'Courbe douce',
    templateIds: <String>['coeur'],
  );

  static const BoardArenaConfig losange = BoardArenaConfig(
    id: 'losange',
    name: 'Losange',
    subtitle: 'Centre aigu',
    templateIds: <String>['losange'],
  );

  static const BoardArenaConfig cercle = BoardArenaConfig(
    id: 'cercle',
    name: 'Cercle',
    subtitle: 'Anneau simple',
    templateIds: <String>['cercle'],
  );

  static const BoardArenaConfig triangle = BoardArenaConfig(
    id: 'triangle',
    name: 'Triangle',
    subtitle: 'Base large',
    templateIds: <String>['triangle'],
  );

  static const BoardArenaConfig eclair = BoardArenaConfig(
    id: 'eclair',
    name: 'Eclair',
    subtitle: 'Trace rapide',
    templateIds: <String>['eclair'],
  );

  static const BoardArenaConfig lune = BoardArenaConfig(
    id: 'lune',
    name: 'Lune',
    subtitle: 'Croissant leger',
    templateIds: <String>['lune'],
  );

  static const BoardArenaConfig soleil = BoardArenaConfig(
    id: 'soleil',
    name: 'Soleil',
    subtitle: 'Noyau rayonne',
    templateIds: <String>['soleil'],
  );

  static const BoardArenaConfig spirale = BoardArenaConfig(
    id: 'spirale',
    name: 'Spirale',
    subtitle: 'Rotation interne',
    templateIds: <String>['spirale'],
  );

  static const BoardArenaConfig feuille = BoardArenaConfig(
    id: 'feuille',
    name: 'Feuille',
    subtitle: 'Silhouette organique',
    templateIds: <String>['feuille'],
  );

  static const BoardArenaConfig fleur = BoardArenaConfig(
    id: 'fleur',
    name: 'Fleur',
    subtitle: 'Petales larges',
    templateIds: <String>['fleur'],
  );

  static const BoardArenaConfig lotus = BoardArenaConfig(
    id: 'lotus',
    name: 'Lotus',
    subtitle: 'Centre sacre',
    templateIds: <String>['lotus'],
  );

  static const BoardArenaConfig bambou = BoardArenaConfig(
    id: 'bambou',
    name: 'Bambou',
    subtitle: 'Tiges empilees',
    templateIds: <String>['bambou'],
  );

  static const BoardArenaConfig montagne = BoardArenaConfig(
    id: 'montagne',
    name: 'Montagne',
    subtitle: 'Pic central',
    templateIds: <String>['montagne'],
  );

  static const BoardArenaConfig vague = BoardArenaConfig(
    id: 'vague',
    name: 'Vague',
    subtitle: 'Courbe mobile',
    templateIds: <String>['vague'],
  );

  static const BoardArenaConfig nuage = BoardArenaConfig(
    id: 'nuage',
    name: 'Nuage',
    subtitle: 'Masse souple',
    templateIds: <String>['nuage'],
  );

  static const BoardArenaConfig arbre = BoardArenaConfig(
    id: 'arbre',
    name: 'Arbre',
    subtitle: 'Canopée haute',
    templateIds: <String>['arbre'],
  );

  static const BoardArenaConfig petale = BoardArenaConfig(
    id: 'petale',
    name: 'Petale',
    subtitle: 'Courbe courte',
    templateIds: <String>['petale'],
  );

  static const BoardArenaConfig graine = BoardArenaConfig(
    id: 'graine',
    name: 'Graine',
    subtitle: 'Noyau dense',
    templateIds: <String>['graine'],
  );

  static const BoardArenaConfig porte = BoardArenaConfig(
    id: 'porte',
    name: 'Porte',
    subtitle: 'Cadre ferme',
    templateIds: <String>['porte'],
  );

  static const BoardArenaConfig palais = BoardArenaConfig(
    id: 'palais',
    name: 'Palais',
    subtitle: 'Bloc noble',
    templateIds: <String>['palais'],
  );

  static const BoardArenaConfig arche = BoardArenaConfig(
    id: 'arche',
    name: 'Arche',
    subtitle: 'Passage leve',
    templateIds: <String>['arche'],
  );

  static const BoardArenaConfig jardin = BoardArenaConfig(
    id: 'jardin',
    name: 'Jardin',
    subtitle: 'Cour interieure',
    templateIds: <String>['jardin'],
  );

  static const BoardArenaConfig escalier = BoardArenaConfig(
    id: 'escalier',
    name: 'Escalier',
    subtitle: 'Progression laterale',
    templateIds: <String>['escalier'],
  );

  static const BoardArenaConfig galerie = BoardArenaConfig(
    id: 'galerie',
    name: 'Galerie',
    subtitle: 'Allées encadrees',
    templateIds: <String>['galerie'],
  );

  static const BoardArenaConfig tourDouble = BoardArenaConfig(
    id: 'tour_double',
    name: 'Tours',
    subtitle: 'Double noyau',
    templateIds: <String>['tour_double'],
  );

  static const BoardArenaConfig courInterieure = BoardArenaConfig(
    id: 'cour_interieure',
    name: 'Cour',
    subtitle: 'Centre ouvert',
    templateIds: <String>['cour_interieure'],
  );

  static const BoardArenaConfig toiture = BoardArenaConfig(
    id: 'toiture',
    name: 'Toiture',
    subtitle: 'Pente marquee',
    templateIds: <String>['toiture'],
  );

  static const BoardArenaConfig hall = BoardArenaConfig(
    id: 'hall',
    name: 'Hall',
    subtitle: 'Bloc central',
    templateIds: <String>['hall'],
  );

  static const BoardArenaConfig dragon = BoardArenaConfig(
    id: 'dragon',
    name: 'Dragon',
    subtitle: 'Courbe mythique',
    templateIds: <String>['dragon'],
  );

  static const BoardArenaConfig phenix = BoardArenaConfig(
    id: 'phenix',
    name: 'Phenix',
    subtitle: 'Ailes ouvertes',
    templateIds: <String>['phenix'],
  );

  static const BoardArenaConfig tigre = BoardArenaConfig(
    id: 'tigre',
    name: 'Tigre',
    subtitle: 'Rayures larges',
    templateIds: <String>['tigre'],
  );

  static const BoardArenaConfig serpent = BoardArenaConfig(
    id: 'serpent',
    name: 'Serpent',
    subtitle: 'Trajet sinueux',
    templateIds: <String>['serpent'],
  );

  static const BoardArenaConfig masque = BoardArenaConfig(
    id: 'masque',
    name: 'Masque',
    subtitle: 'Visage rituel',
    templateIds: <String>['masque'],
  );

  static const BoardArenaConfig flamme = BoardArenaConfig(
    id: 'flamme',
    name: 'Flamme',
    subtitle: 'Montee vive',
    templateIds: <String>['flamme'],
  );

  static const BoardArenaConfig sceau = BoardArenaConfig(
    id: 'sceau',
    name: 'Sceau',
    subtitle: 'Cadre sacre',
    templateIds: <String>['sceau'],
  );

  static const BoardArenaConfig relique = BoardArenaConfig(
    id: 'relique',
    name: 'Relique',
    subtitle: 'Objet ancien',
    templateIds: <String>['relique'],
  );

  static const BoardArenaConfig totem = BoardArenaConfig(
    id: 'totem',
    name: 'Totem',
    subtitle: 'Colonne rituelle',
    templateIds: <String>['totem'],
  );

  static const BoardArenaConfig orbe = BoardArenaConfig(
    id: 'orbe',
    name: 'Orbe',
    subtitle: 'Sphere pleine',
    templateIds: <String>['orbe'],
  );

  static const BoardArenaConfig letterA = BoardArenaConfig(
    id: 'letter_a',
    name: 'A',
    subtitle: 'Lettre A',
    templateIds: <String>['letter_a'],
  );

  static const BoardArenaConfig letterB = BoardArenaConfig(
    id: 'letter_b',
    name: 'B',
    subtitle: 'Lettre B',
    templateIds: <String>['letter_b'],
  );

  static const BoardArenaConfig letterC = BoardArenaConfig(
    id: 'letter_c',
    name: 'C',
    subtitle: 'Lettre C',
    templateIds: <String>['letter_c'],
  );

  static const BoardArenaConfig letterD = BoardArenaConfig(
    id: 'letter_d',
    name: 'D',
    subtitle: 'Lettre D',
    templateIds: <String>['letter_d'],
  );

  static const BoardArenaConfig letterE = BoardArenaConfig(
    id: 'letter_e',
    name: 'E',
    subtitle: 'Lettre E',
    templateIds: <String>['letter_e'],
  );

  static const BoardArenaConfig letterF = BoardArenaConfig(
    id: 'letter_f',
    name: 'F',
    subtitle: 'Lettre F',
    templateIds: <String>['letter_f'],
  );

  static const BoardArenaConfig letterG = BoardArenaConfig(
    id: 'letter_g',
    name: 'G',
    subtitle: 'Lettre G',
    templateIds: <String>['letter_g'],
  );

  static const BoardArenaConfig letterH = BoardArenaConfig(
    id: 'letter_h',
    name: 'H',
    subtitle: 'Lettre H',
    templateIds: <String>['letter_h'],
  );

  static const BoardArenaConfig letterI = BoardArenaConfig(
    id: 'letter_i',
    name: 'I',
    subtitle: 'Lettre I',
    templateIds: <String>['letter_i'],
  );

  static const BoardArenaConfig letterJ = BoardArenaConfig(
    id: 'letter_j',
    name: 'J',
    subtitle: 'Lettre J',
    templateIds: <String>['letter_j'],
  );

  static const BoardArenaConfig letterK = BoardArenaConfig(
    id: 'letter_k',
    name: 'K',
    subtitle: 'Lettre K',
    templateIds: <String>['letter_k'],
  );

  static const BoardArenaConfig letterL = BoardArenaConfig(
    id: 'letter_l',
    name: 'L',
    subtitle: 'Lettre L',
    templateIds: <String>['letter_l'],
  );

  static const BoardArenaConfig letterM = BoardArenaConfig(
    id: 'letter_m',
    name: 'M',
    subtitle: 'Lettre M',
    templateIds: <String>['letter_m'],
  );

  static const BoardArenaConfig letterN = BoardArenaConfig(
    id: 'letter_n',
    name: 'N',
    subtitle: 'Lettre N',
    templateIds: <String>['letter_n'],
  );

  static const BoardArenaConfig letterO = BoardArenaConfig(
    id: 'letter_o',
    name: 'O',
    subtitle: 'Lettre O',
    templateIds: <String>['letter_o'],
  );

  static const BoardArenaConfig letterP = BoardArenaConfig(
    id: 'letter_p',
    name: 'P',
    subtitle: 'Lettre P',
    templateIds: <String>['letter_p'],
  );

  static const BoardArenaConfig letterQ = BoardArenaConfig(
    id: 'letter_q',
    name: 'Q',
    subtitle: 'Lettre Q',
    templateIds: <String>['letter_q'],
  );

  static const BoardArenaConfig letterR = BoardArenaConfig(
    id: 'letter_r',
    name: 'R',
    subtitle: 'Lettre R',
    templateIds: <String>['letter_r'],
  );

  static const BoardArenaConfig letterS = BoardArenaConfig(
    id: 'letter_s',
    name: 'S',
    subtitle: 'Lettre S',
    templateIds: <String>['letter_s'],
  );

  static const BoardArenaConfig letterT = BoardArenaConfig(
    id: 'letter_t',
    name: 'T',
    subtitle: 'Lettre T',
    templateIds: <String>['letter_t'],
  );

  static const BoardArenaConfig letterU = BoardArenaConfig(
    id: 'letter_u',
    name: 'U',
    subtitle: 'Lettre U',
    templateIds: <String>['letter_u'],
  );

  static const BoardArenaConfig letterV = BoardArenaConfig(
    id: 'letter_v',
    name: 'V',
    subtitle: 'Lettre V',
    templateIds: <String>['letter_v'],
  );

  static const BoardArenaConfig letterW = BoardArenaConfig(
    id: 'letter_w',
    name: 'W',
    subtitle: 'Lettre W',
    templateIds: <String>['letter_w'],
  );

  static const BoardArenaConfig letterX = BoardArenaConfig(
    id: 'letter_x',
    name: 'X',
    subtitle: 'Lettre X',
    templateIds: <String>['letter_x'],
  );

  static const BoardArenaConfig letterY = BoardArenaConfig(
    id: 'letter_y',
    name: 'Y',
    subtitle: 'Lettre Y',
    templateIds: <String>['letter_y'],
  );

  static const BoardArenaConfig letterZ = BoardArenaConfig(
    id: 'letter_z',
    name: 'Z',
    subtitle: 'Lettre Z',
    templateIds: <String>['letter_z'],
  );

  static const List<BoardArenaConfig> all = [
    templeClassique,
    pagode,
    torii,
    eventail,
    couronne,
    pontImperial,
    forteresse,
    sanctuaire,
    terrasse,
    pavillon,
    etoile,
    croix,
    coeur,
    losange,
    cercle,
    triangle,
    eclair,
    lune,
    soleil,
    spirale,
    feuille,
    fleur,
    lotus,
    bambou,
    montagne,
    vague,
    nuage,
    arbre,
    petale,
    graine,
    porte,
    palais,
    arche,
    jardin,
    escalier,
    galerie,
    tourDouble,
    courInterieure,
    toiture,
    hall,
    dragon,
    phenix,
    tigre,
    serpent,
    masque,
    flamme,
    sceau,
    relique,
    totem,
    orbe,
    letterA,
    letterB,
    letterC,
    letterD,
    letterE,
    letterF,
    letterG,
    letterH,
    letterI,
    letterJ,
    letterK,
    letterL,
    letterM,
    letterN,
    letterO,
    letterP,
    letterQ,
    letterR,
    letterS,
    letterT,
    letterU,
    letterV,
    letterW,
    letterX,
    letterY,
    letterZ,
  ];
}
