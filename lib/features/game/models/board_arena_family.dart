import 'package:flutter/material.dart';

import '../../../core/models/arena_scene_theme.dart';
import 'arena_config.dart';

@immutable
class BoardArenaFamily {
  const BoardArenaFamily({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.colors,
    required this.sceneTheme,
    required this.arenas,
  });

  final String id;
  final String name;
  final String subtitle;
  final String description;
  final List<Color> colors;
  final ArenaSceneTheme sceneTheme;
  final List<BoardArenaConfig> arenas;
}

BoardArenaConfig _arena(
  String id,
  String name,
  String subtitle,
  String templateId,
) {
  return BoardArenaConfig(
    id: id,
    name: name,
    subtitle: subtitle,
    templateIds: <String>['$id@$templateId'],
  );
}

class BoardArenaFamilyCatalog {
  static final List<BoardArenaFamily> _catalog = [
    BoardArenaFamily(
      id: 'nature_zen',
      name: 'Nature Zen',
      subtitle: 'Souffle vegetal, eau calme et matieres organiques',
      description:
          'Une famille douce et apaisante, construite autour des formes naturelles et de la respiration visuelle.',
      colors: const [Color(0xFF4D6A53), Color(0xFF8FAF8D), Color(0xFFDCE7D3)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF11281A),
        backgroundMid: Color(0xFF1E3B28),
        backgroundBottom: Color(0xFF0D1710),
        glow: Color(0x665C8D70),
        highlight: Color(0x3378C194),
        motif: ArenaSceneMotif.leaves,
        atmosphereLabel: 'Brume vegetale',
      ),
      arenas: [
        _arena(
          'nature_zen_jardin_lucioles',
          'Jardin des Lucioles',
          'Nocturne vegetal',
          'nuage',
        ),
        _arena(
          'nature_zen_bassin_jade',
          'Bassin de Jade',
          'Eau translucide',
          'cercle',
        ),
        _arena(
          'nature_zen_bambou_silencieux',
          'Bambou Silencieux',
          'Verticalite calme',
          'bambou',
        ),
        _arena(
          'nature_zen_sentier_galets',
          'Sentier des Galets',
          'Chemin meditatif',
          'serpent',
        ),
        _arena(
          'nature_zen_rivage_brume',
          'Rivage de Brume',
          'Croissant humide',
          'lune',
        ),
        _arena(
          'nature_zen_lotus_ivoire',
          'Lotus d Ivoire',
          'Floraison pale',
          'lotus',
        ),
        _arena(
          'nature_zen_terrasse_mousseuse',
          'Terrasse Mousseuse',
          'Paliers de pierre',
          'terrasse',
        ),
        _arena(
          'nature_zen_source_cachee',
          'Source Cachee',
          'Refuge mineral',
          'graine',
        ),
        _arena(
          'nature_zen_verger_matin',
          'Verger du Matin',
          'Lumiere herbacee',
          'arbre',
        ),
        _arena(
          'nature_zen_pavillon_rosees',
          'Pavillon des Rosees',
          'Bois et rosée',
          'pavillon',
        ),
        _arena(
          'nature_zen_sable_cisele',
          'Sable Cisele',
          'Lignes ratissees',
          'galerie',
        ),
        _arena(
          'nature_zen_clairiere_sauge',
          'Clairiere de Sauge',
          'Prairie douce',
          'feuille',
        ),
        _arena(
          'nature_zen_arche_branches',
          'Arche des Branches',
          'Canopée protectrice',
          'arche',
        ),
        _arena(
          'nature_zen_pluie_petales',
          'Pluie de Petales',
          'Fleurs lentes',
          'petale',
        ),
        _arena(
          'nature_zen_etang_nymphes',
          'Etang des Nymphes',
          'Eau hypnotique',
          'orbe',
        ),
        _arena(
          'nature_zen_lisiere_emeraude',
          'Lisiere d Emeraude',
          'Vert profond',
          'jardin',
        ),
        _arena(
          'nature_zen_vallon_paisible',
          'Vallon Paisible',
          'Courbes lentes',
          'vague',
        ),
        _arena(
          'nature_zen_cedres_dormants',
          'Cedres Dormants',
          'Sous bois sombre',
          'porte',
        ),
        _arena(
          'nature_zen_lanterne_mousse',
          'Lanterne de Mousse',
          'Pierre eclairee',
          'sanctuaire',
        ),
        _arena(
          'nature_zen_horizon_riviere',
          'Horizon de Riviere',
          'Ligne d eau',
          'pont_imperial',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'architecture_sacree',
      name: 'Architecture Sacree',
      subtitle: 'Portes, nefs, cours et volumes rituels',
      description:
          'Une progression monumentale faite de sanctuaires, de toitures, d escaliers et d axes ceremoniels.',
      colors: const [Color(0xFF7C5B43), Color(0xFFB39469), Color(0xFFE7D7BA)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF2C1F18),
        backgroundMid: Color(0xFF4A3126),
        backgroundBottom: Color(0xFF18110D),
        glow: Color(0x667A6042),
        highlight: Color(0x33D1B27A),
        motif: ArenaSceneMotif.temple,
        atmosphereLabel: 'Encens et pierre',
      ),
      arenas: [
        _arena(
          'architecture_sacree_temple_brumes',
          'Temple des Brumes',
          'Nef dans l encens',
          'temple_classique',
        ),
        _arena(
          'architecture_sacree_portique_onyx',
          'Portique d Onyx',
          'Seuil massif',
          'porte',
        ),
        _arena(
          'architecture_sacree_sanctuaire_lunaire',
          'Sanctuaire Lunaire',
          'Pierre froide',
          'sanctuaire',
        ),
        _arena(
          'architecture_sacree_escalier_offrandes',
          'Escalier des Offrandes',
          'Progression ceremonielle',
          'escalier',
        ),
        _arena(
          'architecture_sacree_galerie_veilleurs',
          'Galerie des Veilleurs',
          'Colonnade sacree',
          'galerie',
        ),
        _arena(
          'architecture_sacree_cour_encens',
          'Cour de l Encens',
          'Cadre rituel',
          'cour_interieure',
        ),
        _arena(
          'architecture_sacree_toit_clochettes',
          'Toit des Clochettes',
          'Pente sonore',
          'toiture',
        ),
        _arena(
          'architecture_sacree_salle_sutra',
          'Salle du Sutra',
          'Bois et textes',
          'hall',
        ),
        _arena(
          'architecture_sacree_tour_lanternes',
          'Tour des Lanternes',
          'Verticalite noble',
          'tour_double',
        ),
        _arena(
          'architecture_sacree_vestibule_sceau',
          'Vestibule du Sceau',
          'Entree sacralisee',
          'sceau',
        ),
        _arena(
          'architecture_sacree_dome_silence',
          'Dome du Silence',
          'Volume recueilli',
          'orbe',
        ),
        _arena(
          'architecture_sacree_arche_neuf_marches',
          'Arche des Neuf Marches',
          'Montee rituelle',
          'arche',
        ),
        _arena(
          'architecture_sacree_cloitre_cendre',
          'Cloitre de Cendre',
          'Pierre austere',
          'forteresse',
        ),
        _arena(
          'architecture_sacree_pave_prieres',
          'Pave des Prieres',
          'Dalles gravees',
          'terrasse',
        ),
        _arena(
          'architecture_sacree_salle_aurore',
          'Salle de l Aurore',
          'Rays dans la pierre',
          'eventail',
        ),
        _arena(
          'architecture_sacree_gardiens_basalte',
          'Gardiens de Basalte',
          'Masse laterale',
          'forteresse',
        ),
        _arena(
          'architecture_sacree_oratoire_nuees',
          'Oratoire des Nuees',
          'Voiles suspendus',
          'pagode',
        ),
        _arena(
          'architecture_sacree_relique_midi',
          'Relique du Midi',
          'Autel solaire',
          'soleil',
        ),
        _arena(
          'architecture_sacree_crypte_veines_or',
          'Crypte des Veines d Or',
          'Fissures sacrees',
          'losange',
        ),
        _arena(
          'architecture_sacree_porte_dernier_rite',
          'Porte du Dernier Rite',
          'Seuil final',
          'torii',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'animaux_spirituels',
      name: 'Animaux Spirituels',
      subtitle: 'Totems nobles, silhouettes vivantes, energie symbolique',
      description:
          'Des layouts inspires par les creatures tutelaires, sans cartoon, avec une lecture forte et ceremonielle.',
      colors: const [Color(0xFF2E4B4A), Color(0xFF7AAE93), Color(0xFFE6E2CC)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF162B2B),
        backgroundMid: Color(0xFF224242),
        backgroundBottom: Color(0xFF0E1616),
        glow: Color(0x665B9985),
        highlight: Color(0x33A9E2C5),
        motif: ArenaSceneMotif.beast,
        atmosphereLabel: 'Souffle totemique',
      ),
      arenas: [
        _arena(
          'animaux_spirituels_dragon_jade',
          'Dragon de Jade',
          'Courbe souveraine',
          'dragon',
        ),
        _arena(
          'animaux_spirituels_grue_celeste',
          'Grue Celeste',
          'Ailes palees',
          'phenix',
        ),
        _arena(
          'animaux_spirituels_tigre_brume',
          'Tigre de Brume',
          'Tension contenue',
          'tigre',
        ),
        _arena(
          'animaux_spirituels_renard_lanternes',
          'Renard des Lanternes',
          'Malice elegante',
          'masque',
        ),
        _arena(
          'animaux_spirituels_tortue_lac_noir',
          'Tortue du Lac Noir',
          'Carapace stable',
          'orbe',
        ),
        _arena(
          'animaux_spirituels_serpent_opale',
          'Serpent d Opale',
          'Sillage irise',
          'serpent',
        ),
        _arena(
          'animaux_spirituels_cerf_hautes_herbes',
          'Cerf des Hautes Herbes',
          'Ramures nobles',
          'arbre',
        ),
        _arena(
          'animaux_spirituels_phenix_soie',
          'Phenix de Soie',
          'Ailes ceremonielles',
          'phenix',
        ),
        _arena(
          'animaux_spirituels_loup_pins',
          'Loup des Pins',
          'Solitude vigilante',
          'montagne',
        ),
        _arena(
          'animaux_spirituels_carpe_verre',
          'Carpe de Verre',
          'Fluidite prospere',
          'vague',
        ),
        _arena(
          'animaux_spirituels_paon_solaire',
          'Paon Solaire',
          'Couronne irisee',
          'couronne',
        ),
        _arena(
          'animaux_spirituels_corbeau_encre',
          'Corbeau d Encre',
          'Noir satine',
          'eclair',
        ),
        _arena(
          'animaux_spirituels_lion_gardien',
          'Lion Gardien',
          'Protection monumentale',
          'forteresse',
        ),
        _arena(
          'animaux_spirituels_lapin_lunaire',
          'Lapin Lunaire',
          'Douceur nocturne',
          'lune',
        ),
        _arena(
          'animaux_spirituels_biche_givre',
          'Biche de Givre',
          'Grace froide',
          'feuille',
        ),
        _arena(
          'animaux_spirituels_manta_astrale',
          'Manta Astrale',
          'Plan large nocturne',
          'eventail',
        ),
        _arena(
          'animaux_spirituels_dragonne_nuees',
          'Dragonne des Nuees',
          'Protection aerienne',
          'nuage',
        ),
        _arena(
          'animaux_spirituels_hibou_reliques',
          'Hibou des Reliques',
          'Sagesse nocturne',
          'relique',
        ),
        _arena(
          'animaux_spirituels_panthere_velours',
          'Panthere de Velours',
          'Elegance noire',
          'croix',
        ),
        _arena(
          'animaux_spirituels_koi_dernier_courant',
          'Koi du Dernier Courant',
          'Derniere vague',
          'pont_imperial',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'royaume_imperial',
      name: 'Royaume Imperial',
      subtitle: 'Faste maitrise, symetrie, prestige de cour',
      description:
          'Un monde de palais, de bannières, de toits laques et de compositions plus solennelles.',
      colors: const [Color(0xFF7F2F2E), Color(0xFFC89C5F), Color(0xFFF1E0BE)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF341715),
        backgroundMid: Color(0xFF5A2422),
        backgroundBottom: Color(0xFF180D0C),
        glow: Color(0x667C3430),
        highlight: Color(0x33F0C673),
        motif: ArenaSceneMotif.imperial,
        atmosphereLabel: 'Laque et or',
      ),
      arenas: [
        _arena(
          'royaume_imperial_palais_matin',
          'Palais du Matin',
          'Cour d or doux',
          'palais',
        ),
        _arena(
          'royaume_imperial_trone_porcelaine',
          'Trone de Porcelaine',
          'Blanc et bleu imperial',
          'orbe',
        ),
        _arena(
          'royaume_imperial_galerie_jade',
          'Galerie du Jade',
          'Axes de prestige',
          'galerie',
        ),
        _arena(
          'royaume_imperial_cour_bannieres',
          'Cour des Bannieres',
          'Ceremonie d apparat',
          'cour_interieure',
        ),
        _arena(
          'royaume_imperial_toits_soleil_rouge',
          'Toits du Soleil Rouge',
          'Laque et ciel ambre',
          'toiture',
        ),
        _arena(
          'royaume_imperial_pavillon_conseils',
          'Pavillon des Conseils',
          'Strategie de cour',
          'pavillon',
        ),
        _arena(
          'royaume_imperial_orbe_dragon',
          'Orbe du Dragon',
          'Autorite symbolique',
          'orbe',
        ),
        _arena(
          'royaume_imperial_terrasse_eunuques',
          'Terrasse des Eunuques',
          'Allongee et stricte',
          'terrasse',
        ),
        _arena(
          'royaume_imperial_corridor_sceaux',
          'Corridor des Sceaux',
          'Administration sacree',
          'sceau',
        ),
        _arena(
          'royaume_imperial_bassin_lotus_dore',
          'Bassin du Lotus Dore',
          'Opulence calme',
          'lotus',
        ),
        _arena(
          'royaume_imperial_tour_messagers',
          'Tour des Messagers',
          'Veille haute',
          'tour_double',
        ),
        _arena(
          'royaume_imperial_cour_phenix',
          'Cour du Phenix',
          'Renaissance royale',
          'phenix',
        ),
        _arena(
          'royaume_imperial_salle_cent_fenetres',
          'Salle des Cent Fenetres',
          'Lumiere fragmentee',
          'hall',
        ),
        _arena(
          'royaume_imperial_nef_parfums',
          'Nef des Parfums',
          'Lanternes d ambre',
          'temple_classique',
        ),
        _arena(
          'royaume_imperial_jardin_mandat',
          'Jardin du Mandat',
          'Ordre vegetal',
          'jardin',
        ),
        _arena(
          'royaume_imperial_archives_ecarlates',
          'Archives Ecarlates',
          'Coffres laques',
          'forteresse',
        ),
        _arena(
          'royaume_imperial_chambre_ciel_bleu',
          'Chambre du Ciel Bleu',
          'Plafond imperial',
          'cercle',
        ),
        _arena(
          'royaume_imperial_porte_cent_clous',
          'Porte des Cent Clous',
          'Seuil d autorite',
          'porte',
        ),
        _arena(
          'royaume_imperial_coursive_lanternes_blanches',
          'Coursive des Lanternes Blanches',
          'Lueur laiteuse',
          'pont_imperial',
        ),
        _arena(
          'royaume_imperial_heritage_tresor',
          'Heritage du Tresor',
          'Apotheose de cour',
          'couronne',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'mythologie_mystique',
      name: 'Mythologie Mystique',
      subtitle: 'Runes, reliques, brumes astrales et legends',
      description:
          'Une famille plus ésotérique, pensée pour les progressions initiatiques et les finitions mystiques.',
      colors: const [Color(0xFF413759), Color(0xFF8C79A6), Color(0xFFE8E0F0)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF1E1832),
        backgroundMid: Color(0xFF302447),
        backgroundBottom: Color(0xFF100D18),
        glow: Color(0x667565A1),
        highlight: Color(0x33C8B5FF),
        motif: ArenaSceneMotif.mystic,
        atmosphereLabel: 'Rune et eclipse',
      ),
      arenas: [
        _arena(
          'mythologie_mystique_relique_anciens',
          'Relique des Anciens',
          'Autel pierre lune',
          'relique',
        ),
        _arena(
          'mythologie_mystique_oracle_mers_sombres',
          'Oracle des Mers Sombres',
          'Reflets d indigo',
          'vague',
        ),
        _arena(
          'mythologie_mystique_crypte_astre',
          'Crypte de l Astre',
          'Voûte constellee',
          'cercle',
        ),
        _arena(
          'mythologie_mystique_pont_chimeres',
          'Pont des Chimeres',
          'Passage fragile',
          'pont_imperial',
        ),
        _arena(
          'mythologie_mystique_sceau_obsidienne',
          'Sceau de l Obsidienne',
          'Noir rituel',
          'sceau',
        ),
        _arena(
          'mythologie_mystique_couronne_hecate',
          'Couronne d Hecate',
          'Rites nocturnes',
          'couronne',
        ),
        _arena(
          'mythologie_mystique_nef_sirenes',
          'Nef des Sirenes',
          'Appel abyssal',
          'temple_classique',
        ),
        _arena(
          'mythologie_mystique_fossile_titan',
          'Fossile du Titan',
          'Grandeur oubliee',
          'montagne',
        ),
        _arena(
          'mythologie_mystique_miroir_fates',
          'Miroir des Fates',
          'Destin suspendu',
          'losange',
        ),
        _arena(
          'mythologie_mystique_breche_basilic',
          'Breche du Basilic',
          'Faille dangereuse',
          'eclair',
        ),
        _arena(
          'mythologie_mystique_harpe_nuees',
          'Harpe des Nuees',
          'Lyrisme irreel',
          'eventail',
        ),
        _arena(
          'mythologie_mystique_sanctum_minotaure',
          'Sanctum du Minotaure',
          'Coeur labyrinthique',
          'hall',
        ),
        _arena(
          'mythologie_mystique_comete_veilleurs',
          'Comete des Veilleurs',
          'Presage lumineux',
          'eclair',
        ),
        _arena(
          'mythologie_mystique_ronce_ambroisie',
          'Ronce d Ambroisie',
          'Vegetal divin',
          'spirale',
        ),
        _arena(
          'mythologie_mystique_tresor_atlantis',
          'Tresor d Atlantis',
          'Luxe englouti',
          'palais',
        ),
        _arena(
          'mythologie_mystique_veine_cyclope',
          'Veine du Cyclope',
          'Force minerale',
          'orbe',
        ),
        _arena(
          'mythologie_mystique_porte_ether',
          'Porte d Ether',
          'Passage irreel',
          'arche',
        ),
        _arena(
          'mythologie_mystique_lyre_crepuscule',
          'Lyre du Crepuscule',
          'Fin de jour legendaire',
          'lune',
        ),
        _arena(
          'mythologie_mystique_temple_masques',
          'Temple des Masques',
          'Visages anciens',
          'masque',
        ),
        _arena(
          'mythologie_mystique_ascension_dieux',
          'Ascension des Dieux',
          'Apotheose mythique',
          'triangle',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'elements_primordiaux',
      name: 'Elements Primordiaux',
      subtitle: 'Flux, braise, givre, vent et masse naturelle',
      description:
          'Des maps plus dynamiques inspirees des forces naturelles, tout en conservant la lisibilite du plateau.',
      colors: const [Color(0xFF6E4A3C), Color(0xFFCC8D60), Color(0xFFF2D7B0)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF2E1E17),
        backgroundMid: Color(0xFF533427),
        backgroundBottom: Color(0xFF140E0A),
        glow: Color(0x669B5A3D),
        highlight: Color(0x33E8A973),
        motif: ArenaSceneMotif.elemental,
        atmosphereLabel: 'Matiere en tension',
      ),
      arenas: [
        _arena(
          'elements_primordiaux_cratere_soie',
          'Cratere de Soie',
          'Lave noble',
          'orbe',
        ),
        _arena(
          'elements_primordiaux_dune_opale',
          'Dune d Opale',
          'Sable silencieux',
          'vague',
        ),
        _arena(
          'elements_primordiaux_cascade_azur',
          'Cascade d Azur',
          'Chute claire',
          'pont_imperial',
        ),
        _arena(
          'elements_primordiaux_pic_givre',
          'Pic de Givre',
          'Sommet froid',
          'triangle',
        ),
        _arena(
          'elements_primordiaux_faille_braise',
          'Faille de Braise',
          'Rupture incandescente',
          'eclair',
        ),
        _arena(
          'elements_primordiaux_nuage_quartz',
          'Nuage de Quartz',
          'Vapeur cristalline',
          'nuage',
        ),
        _arena(
          'elements_primordiaux_maree_verre',
          'Maree de Verre',
          'Eau polie',
          'vague',
        ),
        _arena(
          'elements_primordiaux_pinacle_vents',
          'Pinacle des Vents',
          'Verticalite aerienne',
          'tour_double',
        ),
        _arena(
          'elements_primordiaux_caverne_sel',
          'Caverne de Sel',
          'Purete minerale',
          'hall',
        ),
        _arena(
          'elements_primordiaux_foret_orage',
          'Foret d Orage',
          'Tension sylvestre',
          'arbre',
        ),
        _arena(
          'elements_primordiaux_riviere_mercure',
          'Riviere de Mercure',
          'Flux metallique',
          'serpent',
        ),
        _arena(
          'elements_primordiaux_terrasse_cendre',
          'Terrasse de Cendre',
          'Paliers apres feu',
          'terrasse',
        ),
        _arena(
          'elements_primordiaux_murmure_glaciers',
          'Murmure des Glaciers',
          'Cristal massif',
          'forteresse',
        ),
        _arena(
          'elements_primordiaux_oasis_vent_blanc',
          'Oasis du Vent Blanc',
          'Refuge de sable',
          'cercle',
        ),
        _arena(
          'elements_primordiaux_foudre_minuit',
          'Foudre de Minuit',
          'Veine de nuit',
          'eclair',
        ),
        _arena(
          'elements_primordiaux_grotte_sources',
          'Grotte des Sources',
          'Vitalite profonde',
          'graine',
        ),
        _arena(
          'elements_primordiaux_delta_lune',
          'Delta de Lune',
          'Canaux argentés',
          'pagode',
        ),
        _arena(
          'elements_primordiaux_pilier_magma',
          'Pilier de Magma',
          'Colonne de feu',
          'totem',
        ),
        _arena(
          'elements_primordiaux_vallee_brises_fines',
          'Vallee des Brises Fines',
          'Air dessine',
          'feuille',
        ),
        _arena(
          'elements_primordiaux_coeur_primordiaux',
          'Coeur des Primordiaux',
          'Fusion elementaire',
          'soleil',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'geometrie_sacree',
      name: 'Geometrie Sacree',
      subtitle: 'Symetrie, axes, mandalas et precision premium',
      description:
          'Une famille fondee sur les formes pures, la lecture instantanee et la beauté de l ordre.',
      colors: const [Color(0xFF47525E), Color(0xFF9BA9B7), Color(0xFFE7EDF1)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF18222A),
        backgroundMid: Color(0xFF273540),
        backgroundBottom: Color(0xFF0F1519),
        glow: Color(0x66718B9F),
        highlight: Color(0x33C7D7E6),
        motif: ArenaSceneMotif.geometric,
        atmosphereLabel: 'Ordre lumineux',
      ),
      arenas: [
        _arena(
          'geometrie_sacree_mandala_or',
          'Mandala d Or',
          'Concentrique noble',
          'couronne',
        ),
        _arena(
          'geometrie_sacree_hexagone_veilleurs',
          'Hexagone des Veilleurs',
          'Precision stable',
          'cercle',
        ),
        _arena(
          'geometrie_sacree_spirale_quartz',
          'Spirale de Quartz',
          'Hypnose claire',
          'spirale',
        ),
        _arena(
          'geometrie_sacree_croix_lumen',
          'Croix de Lumen',
          'Axes lumineux',
          'croix',
        ),
        _arena(
          'geometrie_sacree_orbe_isometrique',
          'Orbe Isometrique',
          'Sphere facettee',
          'orbe',
        ),
        _arena(
          'geometrie_sacree_rosace_pierre',
          'Rosace de Pierre',
          'Petales graves',
          'fleur',
        ),
        _arena(
          'geometrie_sacree_cube_verre',
          'Cube de Verre',
          'Carre multicouche',
          'hall',
        ),
        _arena(
          'geometrie_sacree_portail_phi',
          'Portail Phi',
          'Arche proportionnee',
          'arche',
        ),
        _arena(
          'geometrie_sacree_etoile_axes',
          'Etoile des Axes',
          'Rayonnement net',
          'etoile',
        ),
        _arena(
          'geometrie_sacree_trame_ivoire',
          'Trame d Ivoire',
          'Quadrillage doux',
          'galerie',
        ),
        _arena(
          'geometrie_sacree_voute_mobius',
          'Voute Mobius',
          'Boucle torsadee',
          'serpent',
        ),
        _arena(
          'geometrie_sacree_prisme_sacre',
          'Prisme Sacre',
          'Triangle poli',
          'triangle',
        ),
        _arena(
          'geometrie_sacree_anneau_nombres',
          'Anneau des Nombres',
          'Segment radial',
          'cercle',
        ),
        _arena(
          'geometrie_sacree_dome_symetrie',
          'Dome de Symetrie',
          'Courbe parfaite',
          'orbe',
        ),
        _arena(
          'geometrie_sacree_ligne_harmonies',
          'Ligne des Harmonies',
          'Progression lineaire',
          'pont_imperial',
        ),
        _arena(
          'geometrie_sacree_jardin_fractal',
          'Jardin Fractal',
          'Ramification precise',
          'feuille',
        ),
        _arena(
          'geometrie_sacree_sceau_polygones',
          'Sceau des Polygones',
          'Centre facette',
          'sceau',
        ),
        _arena(
          'geometrie_sacree_escalier_radial',
          'Escalier Radial',
          'Paliers orbitaux',
          'escalier',
        ),
        _arena(
          'geometrie_sacree_halo_point_zero',
          'Halo du Point Zero',
          'Vide central',
          'couronne',
        ),
        _arena(
          'geometrie_sacree_cathedrale_formes',
          'Cathedrale des Formes',
          'Apotheose geometrique',
          'temple_classique',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'cosmos_astral',
      name: 'Cosmos Astral',
      subtitle: 'Orbites, halos, nuit profonde et merveilles stellaires',
      description:
          'Un monde contemplatif construit autour des anneaux, des lunes, des constellations et des silhouettes cosmiques.',
      colors: const [Color(0xFF24344F), Color(0xFF677EAD), Color(0xFFDCE5FF)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF0F1B33),
        backgroundMid: Color(0xFF1A2846),
        backgroundBottom: Color(0xFF090E17),
        glow: Color(0x665871A8),
        highlight: Color(0x33B9CBFF),
        motif: ArenaSceneMotif.cosmic,
        atmosphereLabel: 'Halo stellaire',
      ),
      arenas: [
        _arena(
          'cosmos_astral_sanctuaire_lunaire_noir',
          'Sanctuaire Lunaire Noir',
          'Croissant sacre',
          'lune',
        ),
        _arena(
          'cosmos_astral_orbite_argent',
          'Orbite d Argent',
          'Anneaux fins',
          'cercle',
        ),
        _arena(
          'cosmos_astral_nebuleuse_soie',
          'Nebuleuse de Soie',
          'Nuage violet doux',
          'nuage',
        ),
        _arena(
          'cosmos_astral_portail_andromede',
          'Portail d Andromede',
          'Seuil spatial',
          'arche',
        ),
        _arena(
          'cosmos_astral_comete_jade',
          'Comete de Jade',
          'Trainee froide',
          'eclair',
        ),
        _arena(
          'cosmos_astral_dome_constellations',
          'Dome des Constellations',
          'Voute astrale',
          'orbe',
        ),
        _arena(
          'cosmos_astral_maree_selene',
          'Maree Selene',
          'Reflets lunaires',
          'vague',
        ),
        _arena(
          'cosmos_astral_aube_saturne',
          'Aube de Saturne',
          'Anneau royal',
          'couronne',
        ),
        _arena(
          'cosmos_astral_crypte_astres',
          'Crypte des Astres',
          'Memoire stellaire',
          'hall',
        ),
        _arena(
          'cosmos_astral_miroir_nova',
          'Miroir de Nova',
          'Eclat dans le noir',
          'losange',
        ),
        _arena(
          'cosmos_astral_jardin_orbite',
          'Jardin d Orbite',
          'Spheres et arcs',
          'spirale',
        ),
        _arena(
          'cosmos_astral_pluie_meteores',
          'Pluie de Meteores',
          'Diagonales du ciel',
          'eclair',
        ),
        _arena(
          'cosmos_astral_couronne_urania',
          'Couronne d Urania',
          'Rayonnement stellaire',
          'etoile',
        ),
        _arena(
          'cosmos_astral_sphere_minuit',
          'Sphere de Minuit',
          'Noir profond',
          'orbe',
        ),
        _arena(
          'cosmos_astral_balcon_planetes',
          'Balcon des Planetes',
          'Plateforme cosmique',
          'pont_imperial',
        ),
        _arena(
          'cosmos_astral_voie_mercure',
          'Voie de Mercure',
          'Trajet rapide',
          'serpent',
        ),
        _arena(
          'cosmos_astral_rosace_galaxies',
          'Rosace des Galaxies',
          'Fleur cosmique',
          'fleur',
        ),
        _arena(
          'cosmos_astral_falaises_lune_bleue',
          'Falaises de Lune Bleue',
          'Masse pale',
          'montagne',
        ),
        _arena(
          'cosmos_astral_sillage_orion',
          'Sillage d Orion',
          'Arc de chasseur',
          'eventail',
        ),
        _arena(
          'cosmos_astral_trone_etoiles',
          'Trone des Etoiles',
          'Apotheose celeste',
          'palais',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'jardins_saisons',
      name: 'Jardins & Saisons',
      subtitle: 'Floraison, givre, pluies fines et cycles vivants',
      description:
          'Une famille emotionnelle, collectionnable et tres lisible, rythmee par les saisons et les biomes de jardin.',
      colors: const [Color(0xFF7A8456), Color(0xFFC4A872), Color(0xFFF2E7C8)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF252A17),
        backgroundMid: Color(0xFF3A4022),
        backgroundBottom: Color(0xFF14160D),
        glow: Color(0x66A59A67),
        highlight: Color(0x33E6C98B),
        motif: ArenaSceneMotif.seasonal,
        atmosphereLabel: 'Cycle delicat',
      ),
      arenas: [
        _arena(
          'jardins_saisons_jardin_cerisiers',
          'Jardin des Cerisiers',
          'Pluie de petals',
          'fleur',
        ),
        _arena(
          'jardins_saisons_serre_rosee',
          'Serre de Rosee',
          'Verre et gouttes',
          'orbe',
        ),
        _arena(
          'jardins_saisons_prairie_solstice',
          'Prairie du Solstice',
          'Lumiere d ete',
          'feuille',
        ),
        _arena(
          'jardins_saisons_verger_ambre',
          'Verger d Ambre',
          'Automne recolte',
          'arbre',
        ),
        _arena(
          'jardins_saisons_neige_camelia',
          'Neige de Camelia',
          'Hiver floral',
          'lotus',
        ),
        _arena(
          'jardins_saisons_allee_glycines',
          'Allee des Glycines',
          'Galerie suspendue',
          'galerie',
        ),
        _arena(
          'jardins_saisons_etang_nenuphars',
          'Etang des Nenuphars',
          'Eau calme d ete',
          'cercle',
        ),
        _arena(
          'jardins_saisons_ruisseau_feuilles_rousses',
          'Ruisseau des Feuilles Rousses',
          'Courant cuivré',
          'vague',
        ),
        _arena(
          'jardins_saisons_clairiere_lucioles',
          'Clairiere des Lucioles',
          'Nuit vegetale',
          'nuage',
        ),
        _arena(
          'jardins_saisons_pavillon_premieres_pluies',
          'Pavillon des Premieres Pluies',
          'Bois humide',
          'pavillon',
        ),
        _arena(
          'jardins_saisons_brise_lavande',
          'Brise de Lavande',
          'Bandes florales',
          'eventail',
        ),
        _arena(
          'jardins_saisons_verglas_argent',
          'Verglas d Argent',
          'Glace claire',
          'losange',
        ),
        _arena(
          'jardins_saisons_jardin_lanternes_ete',
          'Jardin des Lanternes d Ete',
          'Fete tranquille',
          'couronne',
        ),
        _arena(
          'jardins_saisons_terrasse_chataignes',
          'Terrasse des Chataignes',
          'Paliers d automne',
          'terrasse',
        ),
        _arena(
          'jardins_saisons_aube_iris',
          'Aube des Iris',
          'Brume printaniere',
          'bambou',
        ),
        _arena(
          'jardins_saisons_cour_koi_automne',
          'Cour des Koi d Automne',
          'Bassin d erables',
          'pont_imperial',
        ),
        _arena(
          'jardins_saisons_givre_matin_bleu',
          'Givre du Matin Bleu',
          'Froid pale',
          'triangle',
        ),
        _arena(
          'jardins_saisons_fruits_dernier_soleil',
          'Fruits du Dernier Soleil',
          'Verger chaud',
          'soleil',
        ),
        _arena(
          'jardins_saisons_jardin_quatre_saisons',
          'Jardin des Quatre Saisons',
          'Quadrants du cycle',
          'croix',
        ),
        _arena(
          'jardins_saisons_floraison_infinie',
          'Floraison Infinie',
          'Synthese du monde',
          'lotus',
        ),
      ],
    ),
    BoardArenaFamily(
      id: 'futurisme_premium',
      name: 'Futurisme Premium',
      subtitle: 'Verre, data, architecture lumineuse et prestige 2026',
      description:
          'Une famille premium plus minimaliste et systemique, avec une sensation de collection haut de gamme.',
      colors: const [Color(0xFF324553), Color(0xFF78A7B6), Color(0xFFE3F1F3)],
      sceneTheme: const ArenaSceneTheme(
        backgroundTop: Color(0xFF131B22),
        backgroundMid: Color(0xFF1D2B35),
        backgroundBottom: Color(0xFF0B1014),
        glow: Color(0x665C98AA),
        highlight: Color(0x339EE7E6),
        motif: ArenaSceneMotif.futuristic,
        atmosphereLabel: 'Verre intelligent',
      ),
      arenas: [
        _arena(
          'futurisme_premium_atrium_opaline',
          'Atrium Opaline',
          'Dome de verre',
          'letter_o',
        ),
        _arena(
          'futurisme_premium_circuit_soie',
          'Circuit de Soie',
          'Flux lumineux',
          'letter_s',
        ),
        _arena(
          'futurisme_premium_pod_horizon',
          'Pod Horizon',
          'Capsule vitree',
          'letter_d',
        ),
        _arena(
          'futurisme_premium_galerie_chrome',
          'Galerie Chrome',
          'Couloir poli',
          'letter_h',
        ),
        _arena(
          'futurisme_premium_jardin_quantique',
          'Jardin Quantique',
          'Nature augmentee',
          'letter_q',
        ),
        _arena(
          'futurisme_premium_sphere_holo',
          'Sphere Holo',
          'Globe translucide',
          'letter_o',
        ),
        _arena(
          'futurisme_premium_porte_isotope',
          'Porte Isotope',
          'Seuil technologique',
          'letter_a',
        ),
        _arena(
          'futurisme_premium_terrasse_neon_ivoire',
          'Terrasse Neon Ivoire',
          'Paliers urbains',
          'letter_t',
        ),
        _arena(
          'futurisme_premium_noyau_prisma',
          'Noyau Prisma',
          'Centre facette',
          'letter_x',
        ),
        _arena(
          'futurisme_premium_voute_data',
          'Voute Data',
          'Canopée numerique',
          'letter_m',
        ),
        _arena(
          'futurisme_premium_sanctum_vectoriel',
          'Sanctum Vectoriel',
          'Axes minimalistes',
          'letter_h',
        ),
        _arena(
          'futurisme_premium_balcon_orbite_urbaine',
          'Balcon d Orbite Urbaine',
          'Skyline premium',
          'letter_u',
        ),
        _arena(
          'futurisme_premium_chambre_cryo',
          'Chambre Cryo',
          'Silence clinique',
          'letter_c',
        ),
        _arena(
          'futurisme_premium_hall_interfaces',
          'Hall des Interfaces',
          'Surfaces flottantes',
          'letter_e',
        ),
        _arena(
          'futurisme_premium_reflet_ceramique',
          'Reflet Ceramique',
          'Luxe satine',
          'letter_b',
        ),
        _arena(
          'futurisme_premium_station_lumen',
          'Station Lumen',
          'Hub rayonnant',
          'letter_k',
        ),
        _arena(
          'futurisme_premium_capsule_aurore',
          'Capsule Aurore',
          'Voyage elegant',
          'letter_p',
        ),
        _arena(
          'futurisme_premium_archive_neural',
          'Archive Neural',
          'Colonnes memoire',
          'letter_n',
        ),
        _arena(
          'futurisme_premium_skyline_verre_noir',
          'Skyline de Verre Noir',
          'Ville abstraite',
          'letter_w',
        ),
        _arena(
          'futurisme_premium_prestige_omega',
          'Prestige Omega',
          'Finale prestige',
          'letter_z',
        ),
      ],
    ),
  ];

  static const List<String> _homeOrder = [
    'nature_zen',
    'mythologie_mystique',
    'animaux_spirituels',
    'royaume_imperial',
    'cosmos_astral',
    'architecture_sacree',
    'jardins_saisons',
    'futurisme_premium',
    'geometrie_sacree',
    'elements_primordiaux',
  ];

  static final List<BoardArenaFamily> all = [
    for (final id in _homeOrder)
      _catalog.firstWhere((family) => family.id == id),
  ];

  static BoardArenaFamily? byId(String id) {
    for (final family in all) {
      if (family.id == id) {
        return family;
      }
    }
    return null;
  }

  static BoardArenaFamily? byArenaId(String arenaId) {
    for (final family in all) {
      for (final arena in family.arenas) {
        if (arena.id == arenaId) {
          return family;
        }
      }
    }
    return null;
  }
}
