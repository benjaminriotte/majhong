import 'package:flutter/material.dart';

enum ArenaSceneMotif {
  leaves,
  temple,
  beast,
  imperial,
  mystic,
  elemental,
  geometric,
  cosmic,
  seasonal,
  futuristic,
}

@immutable
class ArenaSceneTheme {
  const ArenaSceneTheme({
    required this.backgroundTop,
    required this.backgroundMid,
    required this.backgroundBottom,
    required this.glow,
    required this.highlight,
    required this.motif,
    required this.atmosphereLabel,
  });

  final Color backgroundTop;
  final Color backgroundMid;
  final Color backgroundBottom;
  final Color glow;
  final Color highlight;
  final ArenaSceneMotif motif;
  final String atmosphereLabel;
}
