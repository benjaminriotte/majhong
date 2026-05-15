# Arena Mahjong

Document de direction artistique et d'architecture de contenu.

Contraintes respectees:
- aucun changement de gameplay
- aucune modification des regles Mahjong
- aucune modification des pieces
- aucune modification des animations existantes
- aucune modification de l'economie
- aucune modification du systeme d'etoiles
- aucune modification de l'architecture Flutter existante

Objectif:
- 10 grandes familles
- 20 sous-maps par famille
- 200 maps/layouts uniques
- rendu premium zen hypnotique

## Vision globale

Arena Mahjong doit donner une sensation de collection prestigieuse. Les pieces restent universelles et identiques dans tout le jeu. La progression se lit a travers les mondes, les fonds, les lumieres, les particules, les palettes, les transitions et la musique. Chaque famille peut servir de chapitre principal, de saison, d'evenement temporaire ou de theme premium.

La progression ideale:
- debut de monde: silhouettes simples, lumiere epuree, lecture immediate
- milieu de monde: decors plus denses, VFX plus nobles, palettes enrichies
- fin de monde: relief visuel plus dramatique, profondeur atmospherique, ceremonie de completion

Le fil rouge premium:
- fonds en couches lentes
- glow subtil, jamais agressif
- particules peu nombreuses mais qualitatives
- materiaux nobles: pierre, bois, jade, verre, metal brosse, laque, sable, vapeur
- musique contemplative, motifs courts et memorables

# 1. Nature Zen

## Direction artistique
- ambiance: calme organique, respiration, nature disciplinee
- emotion: apaisement, recentrage, purete
- palette: sauge, mousse, creme, bambou, jade pale, brume blanche
- materiaux: bois huile, pierre humide, sable fin, eau lisse, fibres naturelles
- lumiere: aube diffuse, contre-jours doux, reflets aqueux
- shaders: refraction legere sur l'eau, brillance mate sur pierre polie
- effets visuels: feuilles lentes, poussieres lumineuses, ondulations subtiles
- sons: eau, clochettes lointaines, vent doux dans le bambou

## Inspirations visuelles
- architecture: passerelles de jardin, pavillons ouverts, bassins, allées de pierre
- matieres: galets, cedre, mousse, papier washi, graviers traces
- profondeur: plans successifs de feuillages, bassins et silhouettes de collines
- brouillard: voile matinal tres fin, surtout sur les horizons
- glow: reflets perles sur l'eau et halo autour des lanternes de pierre
- effets premium: poussiere doree tres rare, ripples reactifs, feuilles nettes avec motion lent
- animations: eau qui respire, herbes qui oscillent, ombres vegetales mobiles
- FX: petit souffle lors des combos visuels, pluie de petals sur completion

## Bonus monde
- animation de fond: eau calme en boucle et feuilles qui traversent l'ecran
- ambiance meteo: matin humide apres pluie
- particules: pollen doux, brume basse, petals sporadiques
- musique: piano feutre, shakuhachi, nappes organiques
- sons de victoire: cloche de pierre, souffle cristallin
- transition de chargement: cercle d'encre vegetale qui revele la map
- effet quand une etoile est gagnee: fleur lumineuse qui s'ouvre puis se dissipe
- effet quand la map est completee a 100%: pluie de petals ivoire et reflet d'eau plein ecran

## Liste des 20 sous-maps
1. Jardin des Lucioles
- description visuelle: bassin sombre, herbes basses, points d'or flottants
- ambiance: intimite nocturne paisible
- idee de layout: forme ovale douce avec noyau central ouvert
2. Bassin de Jade
- description visuelle: eau verte translucide et dalles minces
- ambiance: serenite pure
- idee de layout: cercle interrompu avec bordures symetriques
3. Bambou Silencieux
- description visuelle: cannes verticales et brume creme
- ambiance: concentration
- idee de layout: colonnes et passerelles etroites
4. Sentier des Galets
- description visuelle: pas japonais sur sable ratisse
- ambiance: meditation rythmique
- idee de layout: chemin serpente a densite progressive
5. Rivage de Brume
- description visuelle: berge claire et voile humide
- ambiance: respiration lente
- idee de layout: croissant large et fluide
6. Lotus d'Ivoire
- description visuelle: petals clairs sur eau laitonnante
- ambiance: raffinement doux
- idee de layout: fleur a coeur dense
7. Terrasse Mousseuse
- description visuelle: marches pierrees couvertes de mousse
- ambiance: nature ancienne
- idee de layout: terrasses superposees
8. Source Cachee
- description visuelle: petite cascade derriere des rochers polis
- ambiance: secret apaisant
- idee de layout: coeur compact et bords libres
9. Verger du Matin
- description visuelle: branchages legers et lumiere laiteuse
- ambiance: renouveau
- idee de layout: canopee et tronc central
10. Pavillon des Rosées
- description visuelle: bois clair et perles d'eau sur les lames
- ambiance: elegance matinale
- idee de layout: toiture simple et socle ouvert
11. Sable Cisele
- description visuelle: motifs ratissees et pierres de repos
- ambiance: precision zen
- idee de layout: geometrie lineaire et zones vides nettes
12. Clairiere de Sauge
- description visuelle: prairie basse et voile vegetal pale
- ambiance: douceur herbacee
- idee de layout: silhouette de feuille large
13. Arche des Branches
- description visuelle: branches courbes encadrant le ciel
- ambiance: protection naturelle
- idee de layout: arc eleve sur base stable
14. Pluie de Petales
- description visuelle: floraison lente sur fond creme
- ambiance: melancolie heureuse
- idee de layout: nuage floral asymetrique
15. Etang des Nymphes
- description visuelle: nenu phars et reflets tres lisses
- ambiance: calme hypnotique
- idee de layout: anneau avec centre libre
16. Lisiere d'Emeraude
- description visuelle: feuillage dense, verts profonds et zones d'ombre
- ambiance: refuge vegetal
- idee de layout: bordure epaisse et centre lumineux
17. Vallon Paisible
- description visuelle: collines rondes et vapeur basse
- ambiance: relachement total
- idee de layout: ondulation en double vague
18. Cedres Dormants
- description visuelle: troncs sombres, air froid, lumiere oblique
- ambiance: recueillement
- idee de layout: piliers et noyau compact
19. Lanterne de Mousse
- description visuelle: pierre ancienne eclairee de l'interieur
- ambiance: sacre discret
- idee de layout: corps central et bras lateraux courts
20. Horizon de Rivière
- description visuelle: eau longue et ciel pale
- ambiance: fin de chapitre respirante
- idee de layout: ligne etendue avec ilots releves

# 2. Architecture Sacree

## Direction artistique
- ambiance: monumentale, silencieuse, rituelle
- emotion: reverence, elevation, discipline
- palette: pierre lune, or pale, encens, ardoise, rouge temple profond
- materiaux: granite poli, bronze patine, bois sombre, papier ceremonial
- lumiere: rais volumetriques, flammes stables, lumiere de sanctuaire
- shaders: poussiere dans les rais, reflets d'or tres contenus
- effets visuels: encens, cendres fines, halos sur bas-reliefs
- sons: bols graves, bois creux, cloches lentes

## Inspirations visuelles
- architecture: sanctuaires, portes monumentales, nefs ouvertes, colonnades
- matieres: pierre taille, laque rouge, dorure usee, motifs graves
- profondeur: enfilades de portes, escaliers ceremoniels, vide vertical
- brouillard: encens en couches hautes, fumee legere dans la profondeur
- glow: or discret sur les arrêtes, lanternes diffuses
- effets premium: ombre volumetrique propre, particules d'encens fines
- animations: flammes calmes, fumee spiralante, poussiere lumineuse
- FX: sceaux lumineux en fin de partie, ondes sacrales douces

## Bonus monde
- animation de fond: encens et rais de lumiere mouvants
- ambiance meteo: air sec, interieur sacralise
- particules: cendres fines, poussiere d'or, fumee ritualisee
- musique: choeurs souffles, percussion bois, cordes lentes
- sons de victoire: gong clair et resonance grave
- transition de chargement: porte de sanctuaire qui s'entrouvre
- effet quand une etoile est gagnee: sceau d'or qui s'imprime puis rayonne
- effet quand la map est completee a 100%: cloche monumentale et pluie de runes lumineuses

## Liste des 20 sous-maps
1. Temple des Brumes
- description visuelle: nef de pierre dans l'encens pale
- ambiance: devotion silencieuse
- idee de layout: temple classique avec coeur central
2. Portique d'Onyx
- description visuelle: arche noire et liseres d'or
- ambiance: puissance contenue
- idee de layout: grande porte rectangulaire
3. Sanctuaire Lunaire
- description visuelle: dalles claires sous un halo froid
- ambiance: recueillement nocturne
- idee de layout: cercle interieur et piliers externes
4. Escalier des Offrandes
- description visuelle: marches profondes et autels bas
- ambiance: progression ceremonielle
- idee de layout: paliers montants
5. Galerie des Veilleurs
- description visuelle: statues laterales et ombres nobles
- ambiance: surveillance sacrée
- idee de layout: couloirs paralleles
6. Cour de l'Encens
- description visuelle: cour ouverte et fumee lente
- ambiance: rite continu
- idee de layout: cadre exterieur avec vide central
7. Toit des Clochettes
- description visuelle: tuiles sombres et bronze suspendu
- ambiance: delicatesse spirituelle
- idee de layout: toiture a pente marquee
8. Salle du Sutra
- description visuelle: rouleaux, bois sombre, lueurs creme
- ambiance: sagesse calme
- idee de layout: bloc central et ailes equilibrees
9. Tour des Lanternes
- description visuelle: niveaux verticaux ponctues de lumiere
- ambiance: ascension
- idee de layout: double noyau eleve
10. Vestibule du Sceau
- description visuelle: dalle gravee et portes massives
- ambiance: seuil initiatique
- idee de layout: rectangle dense et centre marque
11. Dôme du Silence
- description visuelle: coupole pale et air poudreux
- ambiance: suspension du temps
- idee de layout: cercle compact
12. Arche des Neuf Marches
- description visuelle: pierre claire et perspective haute
- ambiance: solennite
- idee de layout: arche avec progression centrale
13. Cloître de Cendre
- description visuelle: colonnade froide et cendres lumineuses
- ambiance: contemplation austere
- idee de layout: cadre quadrangulaire
14. Pavé des Prières
- description visuelle: dalles usees et inscriptions dorees
- ambiance: repetition sacree
- idee de layout: trame reguliere avec noyau serré
15. Salle de l'Aurore
- description visuelle: rais chauds traversant la pierre
- ambiance: renaissance rituelle
- idee de layout: eventail monumental
16. Gardiens de Basalte
- description visuelle: statues sombres et lueurs minimales
- ambiance: crainte noble
- idee de layout: forteresse laterale
17. Oratoire des Nuées
- description visuelle: voiles suspendus et or mat
- ambiance: suspension mystique
- idee de layout: croix a bras courts
18. Relique du Midi
- description visuelle: soleil blanc sur bronze patine
- ambiance: certitude calme
- idee de layout: orbe avec centre plein
19. Crypte des Veines d'Or
- description visuelle: pierre fracturee et filaments lumineux
- ambiance: secret ancien
- idee de layout: losange profond
20. Porte du Dernier Rite
- description visuelle: portail rouge profond et seuil doré
- ambiance: accomplissement
- idee de layout: grand torii densifie

# 3. Animaux Spirituels

## Direction artistique
- ambiance: symbolique, noble, vivante sans cartoon
- emotion: protection, guidance, puissance calme
- palette: jade intense, ivoire, encre, ambre, rouge cinabre, bleu nuit
- materiaux: ecailles laquees, pierre gravee, plumes nacrees, metal fin
- lumiere: contre-jours dramatiques et liseres lumineux
- shaders: iridescence controlee, halos sur motifs animaux
- effets visuels: plumes, traces d'energie, nuages d'encre
- sons: appels lointains, frottements d'ailes, vibrations graves

## Inspirations visuelles
- architecture: autels bestiaires, talismans, fresques, portes de clans
- matieres: jade, nacre, corne polie, bronze ancien
- profondeur: silhouettes animales gigantesques dans le fond
- brouillard: brume selective pour reveler les formes
- glow: yeux, griffes, plumages ou cornes subtilement luminescents
- effets premium: silhouettes reactives dans les nuages, motifs animistes
- animations: souffle du dragon, battement d'ailes abstrait, ondulation de queue
- FX: rugissement visuel silencieux lors des gros moments de progression

## Bonus monde
- animation de fond: silhouettes spirituelles tres lentes dans les nuages
- ambiance meteo: vent leve, voiles de brume et lumiere rase
- particules: plumes, etincelles jade, poussiere d'encre
- musique: tambours doux, cordes asiatiques, nappes animales
- sons de victoire: cri noble transforme en tintement pur
- transition de chargement: trait d'encre qui dessine l'animal totem
- effet quand une etoile est gagnee: marque talismanique qui pulse
- effet quand la map est completee a 100%: apparition pleine silhouette du totem du monde

## Liste des 20 sous-maps
1. Dragon de Jade
- description visuelle: volutes vertes et ecailles lumineuses
- ambiance: puissance sage
- idee de layout: serpent long sinueux
2. Grue Celeste
- description visuelle: ailes palees dans le brouillard
- ambiance: elevation sereine
- idee de layout: grande envergure symetrique
3. Tigre de Brume
- description visuelle: rayures de fumee sur roche sombre
- ambiance: tension maitrisee
- idee de layout: masse laterale et bond central
4. Renard des Lanternes
- description visuelle: lueurs orange dans la nuit laquee
- ambiance: malice elegante
- idee de layout: queue multiple en eventail
5. Tortue du Lac Noir
- description visuelle: carapace polie et reflets profonds
- ambiance: endurance paisible
- idee de layout: dôme dense et base large
6. Serpent d'Opale
- description visuelle: iridescence froide sur fond mineral
- ambiance: fascination hypnotique
- idee de layout: zigzag noble
7. Cerf des Hautes Herbes
- description visuelle: ramures dorees dans l'aube
- ambiance: grace vigilante
- idee de layout: portique organique
8. Phénix de Soie
- description visuelle: plumes rouges et or dans un ciel cendre
- ambiance: renaissance somptueuse
- idee de layout: ailes ouvertes et queue descendante
9. Loup des Pins
- description visuelle: silhouette grise entre troncs brumeux
- ambiance: solitude protectrice
- idee de layout: triangle avance et flancs compacts
10. Carpe de Verre
- description visuelle: nage translucide et reflets d'eau
- ambiance: fluidite prospere
- idee de layout: corps courbe et nageoire finale
11. Paon Solaire
- description visuelle: roue irisee maitrisee
- ambiance: splendeur recueillie
- idee de layout: couronne rayonnante
12. Corbeau d'Encre
- description visuelle: noir satine et liseres bleus
- ambiance: mystere lucide
- idee de layout: ailes repliees et bec central
13. Lion Gardien
- description visuelle: pierre doree et regard fixe
- ambiance: securite monumentale
- idee de layout: bloc central et pattes laterales
14. Lapin Lunaire
- description visuelle: blanc perle sur fond nuit douce
- ambiance: innocence mystique
- idee de layout: oreilles doubles et coeur rond
15. Biche de Givre
- description visuelle: cristaux fins sur fourrure pale
- ambiance: quietude froide
- idee de layout: ramification legere
16. Manta Astrale
- description visuelle: voile bleu nuit et points stellaires
- ambiance: glisse cosmique
- idee de layout: losange aile
17. Dragonne des Nuages
- description visuelle: corps fin dans vapeurs nacrees
- ambiance: protection maternelle
- idee de layout: spirale ouverte
18. Hibou des Reliques
- description visuelle: yeux d'ambre et pierres gravees
- ambiance: sagesse nocturne
- idee de layout: visage symetrique
19. Panthere de Velours
- description visuelle: noir profond et reflets soyeux
- ambiance: luxe predatoire calme
- idee de layout: arche basse et centre dense
20. Koi du Dernier Courant
- description visuelle: eau vive et or blanc
- ambiance: accomplissement fluide
- idee de layout: double vague croisee

# 4. Royaume Imperial

## Direction artistique
- ambiance: prestige, ordre, ceremonie, abondance maitrisee
- emotion: ambition noble, fierte, accomplissement
- palette: rouge laque, or champagne, bleu imperial, ivoire, noir encre
- materiaux: soie, laque, porcelaine, bois sombre, bronze poli
- lumiere: chaude, laterale, architecturale
- shaders: vernis laque, reflets de soie et or brosse
- effets visuels: petales nobles, poussiere doree, rideaux legers
- sons: cithare, percussions douces, soie en mouvement

## Inspirations visuelles
- architecture: palais, trones, cours d'apparat, toits elegants, galeries
- matieres: laque rouge, marbre clair, or discret, soie lourde
- profondeur: succession de cours et d'axes de symetrie
- brouillard: tres faible, remplace par une chaleur diffuse
- glow: liseres d'or sur menuiseries et lanternes
- effets premium: reflets calibrés, ornements nets, draperies lentes
- animations: voiles, bannières, lanternes suspendues, portes qui coulissent
- FX: scintillement ceremonial sur victoire et completion

## Bonus monde
- animation de fond: draperies et lanternes oscillantes
- ambiance meteo: air clair de fin d'apres-midi
- particules: poussiere doree, petals rouge ivoire, confettis soyeux rares
- musique: cordes royales, cloches fines, percussions retenues
- sons de victoire: cliquetis de jade et accord de cour
- transition de chargement: panneaux laques qui glissent
- effet quand une etoile est gagnee: medaillon imperial qui se scelle
- effet quand la map est completee a 100%: rideaux du palais qui s'ouvrent sur une lumiere d'or

## Liste des 20 sous-maps
1. Palais du Matin
- description visuelle: cour rouge claire baignee d'or doux
- ambiance: commencement prestigieux
- idee de layout: palais central classique
2. Trône de Porcelaine
- description visuelle: blanc brillant, bleu fin, accents or
- ambiance: elegance souveraine
- idee de layout: siege monumental
3. Galerie du Jade
- description visuelle: colonnes sombres et incrustations vertes
- ambiance: richesse maitrisee
- idee de layout: couloir symetrique
4. Cour des Bannières
- description visuelle: soies flottantes et pierre claire
- ambiance: ceremonie vivante
- idee de layout: eventail frontal
5. Toits du Soleil Rouge
- description visuelle: tuiles laquees sur ciel ambre
- ambiance: chaleur noble
- idee de layout: superposition de pentes
6. Pavillon des Conseils
- description visuelle: boiseries sombres et lueurs calmes
- ambiance: strategie imperiale
- idee de layout: rectangle dense avec ailes
7. Orbe du Dragon
- description visuelle: sphere doree sur laque noire
- ambiance: autorite mystique
- idee de layout: anneau plein
8. Terrasse des Eunuques
- description visuelle: longues dalles et ombres etirees
- ambiance: ordre silencieux
- idee de layout: escalier lateral
9. Corridor des Sceaux
- description visuelle: rouleaux rouges et tampons or
- ambiance: administration sacree
- idee de layout: ligne centrale ponctuee
10. Bassin du Lotus Doré
- description visuelle: eau pale et fleurs metalliques
- ambiance: opulence apaisante
- idee de layout: fleur royale
11. Tour des Messagers
- description visuelle: hauteur, bannières et ciel bleu imperial
- ambiance: veille officielle
- idee de layout: tour double
12. Cour du Phénix
- description visuelle: fresques ocre et braises nobles
- ambiance: gloire et renaissance
- idee de layout: ailes ouvertes
13. Salle des Cent Fenêtres
- description visuelle: grille bois et lumiere fragmentee
- ambiance: sophistication
- idee de layout: trame raffinée
14. Nef des Parfums
- description visuelle: fumee douce et lanternes d'ambre
- ambiance: intimite palatiale
- idee de layout: vaisseau central et bords libres
15. Jardin du Mandat
- description visuelle: axes parfaits et arbres tailles
- ambiance: harmonie dirigee
- idee de layout: cadre carre et centre ouvert
16. Archives Ecarlates
- description visuelle: rangées de coffres laques
- ambiance: richesse cachee
- idee de layout: masses compactes paralleles
17. Chambre du Ciel Bleu
- description visuelle: plafond pigment bleu profond et or fin
- ambiance: splendeur calme
- idee de layout: dôme royal
18. Porte des Cent Clous
- description visuelle: battants massifs et metal poli
- ambiance: seuil d'autorite
- idee de layout: grand portique
19. Coursive des Lanternes Blanches
- description visuelle: lumiere laiteuse et ombres nettes
- ambiance: serenite de fin de regne
- idee de layout: passerelle allongee
20. Héritage du Trésor
- description visuelle: coffre ouvert dans une pluie d'or mat
- ambiance: accomplissement total
- idee de layout: coeur compact et couronne externe

# 5. Mythologie Mystique

## Direction artistique
- ambiance: legendes, reliques, forces invisibles
- emotion: wonder, mystere, decouverte initiatique
- palette: indigo, amethyste, or pale, pierre de lune, vert nocturne
- materiaux: obsidienne, cristal, parchemin, or use, roche gravee
- lumiere: selective, magique, presque theatrale
- shaders: energy veins, halo runique, reflets cristallins
- effets visuels: runes flottantes, brume astrale, lueurs souterraines
- sons: harmonies etranges, resonances minerales, tintements sacrés

## Inspirations visuelles
- architecture: cryptes nobles, observatoires mythiques, autels perdus
- matieres: roches veinées, cristaux internes, reliques usées
- profondeur: gouffres, arches, ciels impossibles, fragments en suspension
- brouillard: colore discretement par la magie ambiante
- glow: runes, cristaux, fissures lumineuses
- effets premium: rayons dans les cristaux, symboles qui s'animent a bas bruit
- animations: rotation runique, braises froides, fissures vivantes
- FX: revelation progressive du mythe lors de la progression du monde

## Bonus monde
- animation de fond: runes lentes et nuages mystiques
- ambiance meteo: air irreel, temperature incertaine
- particules: glyphes, cendres bleues, poussiere stellaire
- musique: choeurs lointains, harpe sombre, drones minéraux
- sons de victoire: cristal frappé et echo runique
- transition de chargement: rune circulaire qui s'assemble
- effet quand une etoile est gagnee: glyphe en couches qui pulse puis se grave
- effet quand la map est completee a 100%: constellation mythique complete revelee derriere le board

## Liste des 20 sous-maps
1. Relique des Anciens
- description visuelle: autel pierre lune et fragments de texte
- ambiance: archeologie mystique
- idee de layout: socle ceremoniel
2. Oracle des Mers Sombres
- description visuelle: bassins noirs et reflets d'indigo
- ambiance: prediction profonde
- idee de layout: cercle ondulant
3. Crypte de l'Astre
- description visuelle: pierre froide et plafond constellé
- ambiance: sacre cosmique
- idee de layout: dôme interieur
4. Pont des Chimères
- description visuelle: arches dans le vide et vapeurs lumineuses
- ambiance: passage fragile
- idee de layout: double masse reliee
5. Sceau de l'Obsidienne
- description visuelle: noir brillant traverse d'or froid
- ambiance: secret verrouille
- idee de layout: cadre compact
6. Couronne d'Hécate
- description visuelle: croissants, torches violettes et pierre sombre
- ambiance: sorcellerie noble
- idee de layout: couronne nocturne
7. Nef des Sirènes
- description visuelle: bleu profond, nacre, chants absents
- ambiance: appel fascinant
- idee de layout: coque allongee
8. Fossile du Titan
- description visuelle: ossements monumentaux dans la roche
- ambiance: grandeur oubliée
- idee de layout: colonne et bras lateraux
9. Miroir des Fates
- description visuelle: surface argentée et fils lumineux
- ambiance: destin suspendu
- idee de layout: losange reflectif
10. Brèche du Basilic
- description visuelle: fissure verte sur pierre noire
- ambiance: danger immobile
- idee de layout: eclair concentré
11. Harpe des Nuées
- description visuelle: cordes de lumiere dans un ciel nocturne
- ambiance: lyrisme irreel
- idee de layout: eventail tendu
12. Sanctum du Minotaure
- description visuelle: couloirs de pierre et coeur labyrinthe
- ambiance: défi mythique
- idee de layout: centre dense labyrinthique
13. Comète des Veilleurs
- description visuelle: trainée claire traversant l'obscur
- ambiance: presage lumineux
- idee de layout: diagonale vive
14. Ronce d'Ambroisie
- description visuelle: lianes sacrees et fleurs palees
- ambiance: tentation divine
- idee de layout: spirale vegetale
15. Trésor d'Atlantis
- description visuelle: colonnes englouties et or bleuté
- ambiance: luxe perdu
- idee de layout: palais submergé
16. Veine du Cyclope
- description visuelle: roche brute et oeil incandescent
- ambiance: force primaire
- idee de layout: orbe central et contour massif
17. Porte d'Ether
- description visuelle: portail translucide et brume lumineuse
- ambiance: transition entre mondes
- idee de layout: grande arche pure
18. Lyre du Crépuscule
- description visuelle: bois noir, fils d'or, ciel prune
- ambiance: fin de jour legendaire
- idee de layout: courbe harmonique
19. Temple des Masques
- description visuelle: faces anciennes et halos vides
- ambiance: identites oubliees
- idee de layout: visage rituel
20. Ascension des Dieux
- description visuelle: escaliers infinis vers la lumiere blanche
- ambiance: apotheose
- idee de layout: pyramide ceremonielle

# 6. Eléments Primordiaux

## Direction artistique
- ambiance: forces naturelles stylisees et nobles
- emotion: energie, majeste, immersion sensorielle
- palette: braise, saphir, ivoire nuage, vert tempete, ocre mineral
- materiaux: lave vitreuse, givre, vapeur, roche sedimentaire, eau profonde
- lumiere: contrastes francs mais elegants
- shaders: chaleur, condensation, cristaux, poussiere dense
- effets visuels: etincelles lentes, neige fine, gouttelettes, cendres nobles
- sons: eau, feu, vent grave, pierre qui craque

## Inspirations visuelles
- architecture: moins batie, plus sculptée par les elements
- matieres: falaises, magmas, glaces, nuages denses, dunes
- profondeur: horizons massifs, volumes naturels imposants
- brouillard: vapeur, neige, poussiere ou embruns selon le biome
- glow: lave interne, glace translucide, eclairs dans les nuages
- effets premium: particules elementaires tres lisibles, sans saturation
- animations: lave lente, pluie fine, neige tangentielle, air chauffé
- FX: reactions distinctes par famille secondaire d'elements

## Bonus monde
- animation de fond: element dominant vivant en boucle lente
- ambiance meteo: change selon la sous-map mais reste majestueuse
- particules: cendres, neige, embruns, sable, etincelles ou poussiere
- musique: percussions profondes, drones naturels, cordes texturées
- sons de victoire: impact mineral plus resonance elementaire
- transition de chargement: matiere qui envahit l'ecran puis se retire
- effet quand une etoile est gagnee: pulsation de l'element local
- effet quand la map est completee a 100%: fusion harmonieuse de plusieurs elements autour du board

## Liste des 20 sous-maps
1. Cratère de Soie
- description visuelle: lave douce et noir vitrifié
- ambiance: chaleur noble
- idee de layout: orbe compact
2. Dune d'Opale
- description visuelle: sable pale et lignes de vent
- ambiance: silence solaire
- idee de layout: vague longue
3. Cascade d'Azur
- description visuelle: eau pure et embruns luminescents
- ambiance: energie claire
- idee de layout: chute verticale et bassins
4. Pic de Givre
- description visuelle: glace bleue et air net
- ambiance: majesté froide
- idee de layout: triangle eleve
5. Faille de Braise
- description visuelle: roche sombre ouverte par l'incandescence
- ambiance: tension élémentaire
- idee de layout: eclair fissure
6. Nuage de Quartz
- description visuelle: vapeur blanche et cristaux suspendus
- ambiance: douceur irreelle
- idee de layout: masse souple
7. Marée de Verre
- description visuelle: vagues translucides et reflets polis
- ambiance: fluidite hypnotique
- idee de layout: double courbe marine
8. Pinacle des Vents
- description visuelle: ciel haut et particules horizontales
- ambiance: elevation libre
- idee de layout: fleche et arches fines
9. Caverne de Sel
- description visuelle: murs perles et lumiere froide
- ambiance: purete minérale
- idee de layout: chambre centrale
10. Forêt d'Orage
- description visuelle: silhouettes sombres et lueurs électriques lointaines
- ambiance: puissance contenue
- idee de layout: tronc et ramification
11. Rivière de Mercure
- description visuelle: flux argenté et pierre noire
- ambiance: luxe alchimique
- idee de layout: serpent lisse
12. Terrasse de Cendre
- description visuelle: marches grises et braises rares
- ambiance: après-tempête
- idee de layout: paliers denses
13. Murmure des Glaciers
- description visuelle: blocs translucides et brouillard froid
- ambiance: lenteur sublime
- idee de layout: forteresse cristalline
14. Oasis du Vent Blanc
- description visuelle: eau claire dans une tempete de sable douce
- ambiance: refuge miraculeux
- idee de layout: cercle protecteur
15. Foudre de Minuit
- description visuelle: ciel noir et veines violettes
- ambiance: dramatique propre
- idee de layout: zigzag royal
16. Grotte des Sources
- description visuelle: cavite humide et reflets verts
- ambiance: vitalité primitive
- idee de layout: coeur dense et sorties laterales
17. Delta de Lune
- description visuelle: canaux argentés et vase sombre
- ambiance: calme tidal
- idee de layout: fourche et ramification
18. Pillier de Magma
- description visuelle: colonne incandescente et roche mate
- ambiance: force verticale
- idee de layout: totem central
19. Vallée des Brises Fines
- description visuelle: herbes seches et air dessiné
- ambiance: delestage mental
- idee de layout: feuille et ondulation
20. Cœur des Primordiaux
- description visuelle: fusion harmonieuse eau feu air glace
- ambiance: accomplissement cosmique
- idee de layout: mandala elementaire

# 7. Géométrie Sacrée

## Direction artistique
- ambiance: precise, méditative, presque métaphysique
- emotion: clarté, ordre, fascination intellectuelle
- palette: ivoire, or pâle, bleu minéral, graphite, quartz rosé très léger
- materiaux: pierre polie, verre dépoli, métal brossé, marbre clair
- lumiere: nette, architecturale, presque muséale
- shaders: reflets propres, lignes lumineuses fines, transparences superposées
- effets visuels: grilles, halos orbitaux, symboles discrets
- sons: carillons purs, impulsions calmes, résonances cristallines

## Inspirations visuelles
- architecture: atriums, volumes parfaits, salles blanches sacrées
- matieres: marbre, verre, laiton, quartz
- profondeur: couches concentriques, parallax géométrique
- brouillard: minimal, quasi absent pour préserver la lisibilité
- glow: lignes, intersections, centres énergétiques
- effets premium: traits animés lents, motifs qui s'alignent avec précision
- animations: rotations minimes, pulsations régulières, parallaxes nettes
- FX: alignements lumineux lors des étapes de progression

## Bonus monde
- animation de fond: lignes et orbites en rotation lente
- ambiance meteo: air stable, espace sacralisé
- particules: prismes, poussiere blanche, lueurs orthogonales
- musique: synthés zen, cloches de verre, pulses doux
- sons de victoire: accord pur et brillance cristalline
- transition de chargement: motif géométrique qui se construit radialement
- effet quand une etoile est gagnee: intersection lumineuse qui s'active
- effet quand la map est completee a 100%: mandala parfait qui s'assemble derrière le plateau

## Liste des 20 sous-maps
1. Mandala d'Or
- description visuelle: cercles fins et coeur lumineux
- ambiance: équilibre parfait
- idee de layout: couronne concentrique
2. Hexagone des Veilleurs
- description visuelle: pierre claire et arrêtes dorées
- ambiance: vigilance sereine
- idee de layout: ruche noble
3. Spirale de Quartz
- description visuelle: verre laiteux et ligne infinie
- ambiance: hypnose calme
- idee de layout: spirale progressive
4. Croix de Lumen
- description visuelle: axes nets et lumière centrale
- ambiance: purete symbolique
- idee de layout: croix dense
5. Orbe Isométrique
- description visuelle: sphère construite en facettes
- ambiance: abstraction luxueuse
- idee de layout: cercle plein
6. Rosace de Pierre
- description visuelle: pétales gravés dans le marbre
- ambiance: silence architectural
- idee de layout: fleur symétrique
7. Cube de Verre
- description visuelle: transparences superposées et tranches lumineuses
- ambiance: technologie sacrée
- idee de layout: carré multicouche
8. Portail Phi
- description visuelle: proportion d'or et cadre parfait
- ambiance: harmonie rationnelle
- idee de layout: arche calibrée
9. Etoile des Axes
- description visuelle: branches nettes et vide central
- ambiance: orientation intérieure
- idee de layout: étoile rayonnante
10. Trame d'Ivoire
- description visuelle: quadrillage doux sur fond mat
- ambiance: sérénité mathématique
- idee de layout: maillage régulier
11. Voûte Möbius
- description visuelle: ruban continu et halo subtil
- ambiance: fascination élégante
- idee de layout: boucle torsadée
12. Prisme Sacré
- description visuelle: refractions légères et or pâle
- ambiance: pureté lumineuse
- idee de layout: triangle enrichi
13. Anneau des Nombres
- description visuelle: symboles abstraits flottants
- ambiance: sagesse discrète
- idee de layout: cercle à segments
14. Dôme de Symétrie
- description visuelle: demi-sphère claire et reflets contrôlés
- ambiance: ordre apaisant
- idee de layout: courbe stable
15. Ligne des Harmonies
- description visuelle: suites de points lumineux alignés
- ambiance: rythme calme
- idee de layout: progression longitudinale
16. Jardin Fractal
- description visuelle: répétitions délicates dans la pierre
- ambiance: émerveillement précis
- idee de layout: ramification élégante
17. Sceau des Polygones
- description visuelle: surfaces facettées et centre doré
- ambiance: autorité abstraite
- idee de layout: polygone dense
18. Escalier Radial
- description visuelle: marches en rotation autour d'un noyau
- ambiance: ascension conceptuelle
- idee de layout: spiralier en paliers
19. Halo du Point Zéro
- description visuelle: vide blanc et cercle vivant
- ambiance: clarté absolue
- idee de layout: anneau simple
20. Cathédrale des Formes
- description visuelle: composition majestueuse de lignes parfaites
- ambiance: apothéose intellectuelle
- idee de layout: combinaison mandala + piliers

# 8. Cosmos Astral

## Direction artistique
- ambiance: contemplative, infinie, mystique mais lisible
- emotion: émerveillement, vertige doux, désir d'exploration
- palette: bleu nuit, indigo, argent, violet profond, or stellaire
- materiaux: verre noir, poussière cosmique, métal lunaire, cristal astral
- lumiere: halos planétaires, contre-jours stellaires, nébuleuses diffuses
- shaders: parallax spatial, poussière luminescente, reflets lunaires
- effets visuels: étoiles filantes lentes, orbites, aurores discrètes
- sons: nappes profondes, tintements éthérés, basses feutrées

## Inspirations visuelles
- architecture: observatoires, plateformes astrales, portes orbitales
- matieres: métal spatial brossé, roche lunaire, cristaux galactiques
- profondeur: plusieurs couches d'étoiles, nébuleuses et planètes
- brouillard: nuages cosmiques subtils et colorés
- glow: constellations, anneaux planétaires, traînées stellaires
- effets premium: volumétrie spatiale élégante, mouvement lent et noble
- animations: rotations orbitales, scintillements rares, météores doux
- FX: constellations révélées au fil de la progression

## Bonus monde
- animation de fond: orbites planétaires et poussière stellaire lente
- ambiance meteo: vide spatial poétique
- particules: étoiles, micro-comètes, poussière argentée
- musique: synth ambient, cloches cristallines, basses profondes
- sons de victoire: accord astral et traînée brillante
- transition de chargement: constellation qui relie ses points
- effet quand une etoile est gagnee: étoile polaire qui s'allume
- effet quand la map est completee a 100%: galaxie miniature qui fleurit derrière le plateau

## Liste des 20 sous-maps
1. Sanctuaire Lunaire Noir
- description visuelle: pierre sombre et halo argenté
- ambiance: recueillement spatial
- idee de layout: croissant compact
2. Orbite d'Argent
- description visuelle: anneaux fins et fond bleu nuit
- ambiance: fluidité cosmique
- idee de layout: double cercle
3. Nébuleuse de Soie
- description visuelle: nuages violets et bleus très doux
- ambiance: rêve éveillé
- idee de layout: nuage large
4. Portail d'Andromède
- description visuelle: arche métallique et poussière dorée
- ambiance: passage vers l'infini
- idee de layout: grand portique
5. Comète de Jade
- description visuelle: traînée verte froide sur nuit noire
- ambiance: vitesse noble
- idee de layout: diagonale fluide
6. Dôme des Constellations
- description visuelle: voûte étoilée structurée
- ambiance: contemplation savante
- idee de layout: cercle riche
7. Marée Sélène
- description visuelle: reflets lunaires sur matière sombre
- ambiance: calme tidal
- idee de layout: double vague
8. Aube de Saturne
- description visuelle: planète annelée et lueur pêche très discrète
- ambiance: majesté lointaine
- idee de layout: anneau dominant
9. Crypte des Astres
- description visuelle: roche lunaire et glyphes blancs
- ambiance: mémoire céleste
- idee de layout: chambre centrale dense
10. Miroir de Nova
- description visuelle: éclat blanc sur verre noir
- ambiance: émergence pure
- idee de layout: losange brillant
11. Jardin d'Orbite
- description visuelle: sphères flottantes et arcs lumineux
- ambiance: cosmologie paisible
- idee de layout: composition radiale
12. Pluie de Météores
- description visuelle: traînées fines traversant le ciel
- ambiance: intensité contrôlée
- idee de layout: pluie diagonale
13. Couronne d'Urania
- description visuelle: or pâle et étoiles nettes
- ambiance: noblesse céleste
- idee de layout: couronne ouverte
14. Sphère de Minuit
- description visuelle: globe sombre et halo intérieur
- ambiance: silence cosmique
- idee de layout: orbe fermé
15. Balcon des Planètes
- description visuelle: plateforme surplombant plusieurs mondes
- ambiance: élévation contemplative
- idee de layout: terrasse et piliers
16. Voie de Mercure
- description visuelle: lignes rapides et métal froid
- ambiance: agilité astrale
- idee de layout: serpent linéaire
17. Rosace des Galaxies
- description visuelle: spirales multiples et centre blanc
- ambiance: fascination majestueuse
- idee de layout: fleur cosmique
18. Falaises de Lune Bleue
- description visuelle: roches pâles sur ciel indigo
- ambiance: solitude grandiose
- idee de layout: massif en escaliers
19. Sillage d'Orion
- description visuelle: constellation vive et brume noire
- ambiance: chasse noble
- idee de layout: arc tendu
20. Trône des Étoiles
- description visuelle: siège lumineux face à l'infini
- ambiance: apothéose céleste
- idee de layout: trône et couronne finale

# 9. Jardins & Saisons

## Direction artistique
- ambiance: cycle du temps, douceur vivante, collection émotionnelle
- emotion: nostalgie lumineuse, fraîcheur, renouveau
- palette: variable par saison mais toujours adoucie et premium
- materiaux: bois clair, pierre humide, fleurs, neige fine, feuilles, fruits
- lumiere: saisonnière, lisible, sentimentale sans kitsch
- shaders: rosée, givre léger, lumière dorée automnale, pluie de printemps
- effets visuels: pétales, neige, feuilles, pollen, pluie fine
- sons: oiseaux, vent léger, pluie douce, glace fine

## Inspirations visuelles
- architecture: jardins murés, serres, passerelles, vergers, kiosques
- matieres: branchages, graviers, terre noble, verre horticole
- profondeur: plans floraux, arbres, arrière-plans météorologiques
- brouillard: matinal au printemps, presque absent en été, nacré en hiver
- glow: lucioles d'été, neige bleutée, rosée de printemps
- effets premium: transitions saisonnières soignées, particules propres
- animations: pétales, pluie, neige, feuilles, insectes lumineux
- FX: sentiment de collection chapitrée par saison et sous-biome

## Bonus monde
- animation de fond: météo saisonnière lente et végétation mouvante
- ambiance meteo: changeante selon la sous-map, toujours calme
- particules: pétales, pollen, feuilles, flocons, gouttes
- musique: piano léger, cordes fines, instruments naturels
- sons de victoire: carillon saisonnier propre au biome
- transition de chargement: feuille ou pétale qui balaie l'écran
- effet quand une etoile est gagnee: petit bourgeon lumineux ou cristal saisonnier
- effet quand la map est completee a 100%: la saison du monde explose en tableau vivant autour du board

## Liste des 20 sous-maps
1. Jardin des Cerisiers
- description visuelle: pluie de pétales rose ivoire
- ambiance: printemps iconique
- idee de layout: canopée florale
2. Serre de Rosée
- description visuelle: vitres chaudes et gouttes du matin
- ambiance: fraîcheur précieuse
- idee de layout: dôme horticole
3. Prairie du Solstice
- description visuelle: herbes hautes et lumière dorée
- ambiance: été apaisé
- idee de layout: vague ouverte
4. Verger d'Ambre
- description visuelle: feuillage orangé et fruits mûrs
- ambiance: automne récolté
- idee de layout: branches et noyau
5. Neige de Camélia
- description visuelle: blanc pur et fleurs rouges rares
- ambiance: hiver raffiné
- idee de layout: contraste floral dense
6. Allée des Glycines
- description visuelle: grappes suspendues et ombre violette douce
- ambiance: romantisme zen
- idee de layout: galerie pendante
7. Étang des Nénuphars
- description visuelle: eau claire et verts ronds
- ambiance: lenteur estivale
- idee de layout: anneau aquatique
8. Ruisseau des Feuilles Rousses
- description visuelle: courant fin et tapis de cuivre
- ambiance: automne en mouvement
- idee de layout: serpent léger
9. Clairière des Lucioles
- description visuelle: nuit verte et points lumineux
- ambiance: magie douce
- idee de layout: nuage organique
10. Pavillon des Premières Pluies
- description visuelle: bois humide et ciel perle
- ambiance: printemps méditatif
- idee de layout: toiture simple
11. Brise de Lavande
- description visuelle: bandes florales et ciel clair
- ambiance: calme parfumé
- idee de layout: lignes ondulées
12. Verglas d'Argent
- description visuelle: branches givrées et sol lumineux
- ambiance: silence d'hiver
- idee de layout: cristal ramifié
13. Jardin des Lanternes d'Été
- description visuelle: lueurs chaudes et feuillage dense
- ambiance: fête tranquille
- idee de layout: couronne nocturne
14. Terrasse des Châtaignes
- description visuelle: pierre beige et feuilles brunes
- ambiance: chaleur automnale
- idee de layout: terrasses en paliers
15. Aube des Iris
- description visuelle: fleurs élancées dans la brume claire
- ambiance: printemps noble
- idee de layout: verticalité florale
16. Cour des Koi d'Automne
- description visuelle: bassin sombre et érables cuivre
- ambiance: mélancolie luxueuse
- idee de layout: poisson et bassin
17. Givre du Matin Bleu
- description visuelle: lumière froide et herbes gelées
- ambiance: pureté calme
- idee de layout: éventail glacé
18. Fruits du Dernier Soleil
- description visuelle: verger chaud et air d'or
- ambiance: satiété douce
- idee de layout: grappes compactes
19. Jardin des Quatre Saisons
- description visuelle: quadrants saisonniers élégamment reliés
- ambiance: collection totale
- idee de layout: cadran en quatre zones
20. Floraison Infinie
- description visuelle: fusion subtile de tous les biomes
- ambiance: accomplissement vivant
- idee de layout: mandala floral

# 10. Futurisme Premium

## Direction artistique
- ambiance: zen technologique, luxe minimal, sophistication 2026
- emotion: maîtrise, fluidité, projection vers l'avant
- palette: graphite, champagne, cyan doux, blanc lait, bleu pétrole, chrome chaud
- materiaux: verre fumé, aluminium brossé, céramique satinée, lumière diffuse
- lumiere: indirecte, linéaire, architecturée
- shaders: verre, bloom subtil, réflexions propres, scans lents
- effets visuels: lignes de données, particules propres, halos de capteurs
- sons: synthés feutrés, impulsions propres, textures sonores premium

## Inspirations visuelles
- architecture: halls conceptuels, pods, atriums, jardins numériques
- matieres: métal anodisé, verre intelligent, céramique noble
- profondeur: panneaux flottants, couches translucides, espaces épurés
- brouillard: très léger, presque un volume lumineux
- glow: cyan doux, blanc chaud, or technologique discret
- effets premium: interface environnementale, scans lents, surfaces intelligentes
- animations: lignes coulissantes, respirations lumineuses, motifs data atmosphériques
- FX: progression ressentie comme montée de gamme et d'accès exclusif

## Bonus monde
- animation de fond: architecture lumineuse réactive et parallax verre
- ambiance meteo: intérieur climatique contrôlé
- particules: poussière blanche, data motes, scintillements cyan
- musique: ambient électronique feutrée, basses propres, textures aériennes
- sons de victoire: signature audio nette et luxueuse
- transition de chargement: portes de verre et balayage lumineux
- effet quand une etoile est gagnee: badge holo qui se matérialise
- effet quand la map est completee a 100%: scène qui passe en mode prestige avec halo panoramique

## Liste des 20 sous-maps
1. Atrium Opaline
- description visuelle: verre blanc et lumière diffuse
- ambiance: futur serein
- idee de layout: dôme premium
2. Circuit de Soie
- description visuelle: lignes lumineuses sur surface mate
- ambiance: fluidité contrôlée
- idee de layout: tracé sinueux propre
3. Pod Horizon
- description visuelle: capsule vitrée et fond bleu pétrole
- ambiance: isolement luxueux
- idee de layout: orbe et bras courts
4. Galerie Chrome
- description visuelle: métal chaud et reflets précis
- ambiance: sophistication froide
- idee de layout: couloir miroir
5. Jardin Quantique
- description visuelle: végétation stylisée mêlée à des grilles lumineuses
- ambiance: nature augmentée
- idee de layout: feuille fractale
6. Sphère Holo
- description visuelle: globe translucide et scans lents
- ambiance: maîtrise technologique
- idee de layout: cercle dense
7. Porte Isotope
- description visuelle: cadre massif et lumière cyan adoucie
- ambiance: seuil exclusif
- idee de layout: arche techno
8. Terrasse Néon Ivoire
- description visuelle: lignes claires et nuit graphite
- ambiance: skyline zen
- idee de layout: paliers futuristes
9. Noyau Prisma
- description visuelle: facettes de verre et centre lumineux
- ambiance: énergie propre
- idee de layout: losange cristallin
10. Voute Data
- description visuelle: pluie de points fins dans un hall blanc
- ambiance: intelligence calme
- idee de layout: canopée numérique
11. Sanctum Vectoriel
- description visuelle: panneaux flottants et géométrie parfaite
- ambiance: autorité minimaliste
- idee de layout: croix polie
12. Balcon d'Orbite Urbaine
- description visuelle: horizon de mégastructure et lueurs lentes
- ambiance: grandeur contemporaine
- idee de layout: pont et masses latérales
13. Chambre Cryo
- description visuelle: givre sur verre et lumière bleue contenue
- ambiance: silence clinique
- idee de layout: bloc compact
14. Hall des Interfaces
- description visuelle: surfaces tactiles flottantes et halos blancs
- ambiance: contrôle fluide
- idee de layout: grille modulaire
15. Reflet Céramique
- description visuelle: surfaces lisses et ombres nettes
- ambiance: luxe domestique futur
- idee de layout: rectangles emboîtés
16. Station Lumen
- description visuelle: hub central et rayons lumineux
- ambiance: mobilité premium
- idee de layout: étoile technologique
17. Capsule Aurore
- description visuelle: verre teinté et dégradés cyan or
- ambiance: voyage élégant
- idee de layout: goutte profilée
18. Archive Neural
- description visuelle: colonnes de mémoire lumineuse
- ambiance: connaissance augmentée
- idee de layout: tours parallèles
19. Skyline de Verre Noir
- description visuelle: silhouettes verticales et reflets discrets
- ambiance: prestige nocturne
- idee de layout: ville abstraite
20. Prestige Omega
- description visuelle: scène finale immaculée avec or technologique
- ambiance: accomplissement absolu
- idee de layout: synthèse iconique des formes du monde

## Concepts de progression transverses

- Monde 1 a 3: découverte lisible, promesse de collection, sous-maps emblématiques faciles à mémoriser.
- Monde 4 a 7: montée de prestige, diversité visuelle plus marquée, sensation de rareté.
- Monde 8 a 10: aspiration, exclusivité, mondes de statut et de retour quotidien.

- Progression de nommage:
  - entrée de monde: noms doux et accessibles
  - milieu de monde: noms plus mythiques ou cérémoniels
  - fin de monde: noms d'apothéose, d'héritage, de trône, de coeur ou d'ascension

- Usage live ops:
  - chapitres principaux: mondes complets
  - saisons: variation d'un monde avec météo, palette ou musique spéciale
  - battle pass: une famille visuelle premium par cycle
  - événements: sous-sélections thématiques de 5 à 8 maps

- Sensation visée chez le joueur:
  - "je reconnais ce monde immédiatement"
  - "je veux débloquer la prochaine famille"
  - "chaque map a une identité et pas seulement une forme"
  - "les pieces restent familières mais le voyage change"
