import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/models/arena_scene_theme.dart';
import '../../../core/widgets/arena_shell.dart';
import '../../progression/controllers/player_progress_controller.dart';
import '../../../services/audio_service.dart';
import '../../../theme/app_theme.dart';
import '../controllers/game_controller.dart';
import '../models/board_arena_family.dart';
import '../models/game_session_model.dart';
import 'game_screen.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  static const routeName = '/result';

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GameController>();
    final progress = context.watch<PlayerProgressController>();
    final session = controller.lastSession;
    if (session == null) {
      return const SizedBox.shrink();
    }
    final bestTimeSeconds =
        progress.profile.arenaBestTimes[session.boardArenaId] ??
        (session.didWin || session.didClearBoard
            ? session.durationSeconds
            : null);
    final bestScore =
        progress.profile.arenaBestScores[session.boardArenaId] ?? session.score;
    final theme = Theme.of(context);
    final isVictory = session.didWin;
    final headline = isVictory ? 'Belle manche.' : 'Peut mieux faire.';
    final family = BoardArenaFamilyCatalog.byArenaId(session.boardArenaId);
    final sceneTheme = family?.sceneTheme ?? ArenaShell.defaultSceneTheme;
    final familyColors =
        family?.colors ??
        const <Color>[AppTheme.accent, AppTheme.gold, AppTheme.highlight];

    return Scaffold(
      body: ArenaShell(
        sceneTheme: sceneTheme,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: SizedBox.expand(
                child: FittedBox(
                  alignment: Alignment.topCenter,
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: constraints.maxWidth - 32,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: FrostCard(
                            padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                            gradientColors: [
                              sceneTheme.backgroundMid.withValues(alpha: 0.88),
                              sceneTheme.backgroundBottom.withValues(
                                alpha: 0.94,
                              ),
                            ],
                            borderColor: familyColors[1].withValues(
                              alpha: 0.24,
                            ),
                            glowColor: sceneTheme.glow,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  headline,
                                  style: theme.textTheme.headlineLarge
                                      ?.copyWith(
                                        fontWeight: FontWeight.w900,
                                        height: 0.95,
                                      ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Score final ${session.score}',
                                  style: theme.textTheme.headlineSmall
                                      ?.copyWith(
                                        color: familyColors[1],
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                                if (session.earnedStars > 0) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    session.earnedLevelLabel,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      color: AppTheme.textMuted,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 10),
                                const Divider(height: 1, color: AppTheme.line),
                                const SizedBox(height: 10),
                                _Panel(
                                  title: 'Statistiques clefs',
                                  child: _StatsGrid(
                                    session: session,
                                    sceneTheme: sceneTheme,
                                    familyColors: familyColors,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FrostCard(
                          padding: const EdgeInsets.all(14),
                          gradientColors: [
                            sceneTheme.backgroundMid.withValues(alpha: 0.88),
                            sceneTheme.backgroundBottom.withValues(alpha: 0.94),
                          ],
                          borderColor: familyColors[1].withValues(alpha: 0.24),
                          glowColor: sceneTheme.glow,
                          child: _Panel(
                            title: 'Etoiles gagnees',
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Center(
                                  child: _StarsCard(
                                    stars: session.earnedStars,
                                    levelLabel: session.earnedLevelLabel,
                                    sceneTheme: sceneTheme,
                                    familyColors: familyColors,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _BestRunStatsRow(
                                  bestTimeSeconds: bestTimeSeconds,
                                  bestScore: bestScore,
                                  sceneTheme: sceneTheme,
                                  familyColors: familyColors,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: familyColors[0],
                              foregroundColor: AppTheme.textPrimary,
                              side: BorderSide(
                                color: familyColors[2].withValues(alpha: 0.28),
                              ),
                            ),
                            onPressed: () async {
                              await context
                                  .read<AudioService?>()
                                  ?.playMenuConfirm();
                              if (context.mounted) {
                                unawaited(
                                  context.read<GameController>().startNewGame(),
                                );
                                Navigator.pushReplacementNamed(
                                  context,
                                  GameScreen.routeName,
                                );
                              }
                            },
                            child: const Text(
                              'Rejouer',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: familyColors[2],
                              side: BorderSide(
                                color: familyColors[1].withValues(alpha: 0.34),
                              ),
                            ),
                            onPressed: () async {
                              await context
                                  .read<AudioService?>()
                                  ?.playMenuBack();
                              if (context.mounted) {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  HomeScreen.routeName,
                                  (route) => false,
                                );
                              }
                            },
                            child: const Text(
                              'Retour a l accueil',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}

class _BestRunStatsRow extends StatelessWidget {
  const _BestRunStatsRow({
    required this.bestTimeSeconds,
    required this.bestScore,
    required this.sceneTheme,
    required this.familyColors,
  });

  final int? bestTimeSeconds;
  final int bestScore;
  final ArenaSceneTheme sceneTheme;
  final List<Color> familyColors;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _BestRunStatCard(
            icon: Icons.bolt_rounded,
            label: 'Meilleur temps',
            value: bestTimeSeconds == null ? '--' : '${bestTimeSeconds}s',
            sceneTheme: sceneTheme,
            familyColors: familyColors,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _BestRunStatCard(
            icon: Icons.emoji_events_rounded,
            label: 'Meilleur score',
            value: '$bestScore',
            sceneTheme: sceneTheme,
            familyColors: familyColors,
          ),
        ),
      ],
    );
  }
}

class _BestRunStatCard extends StatelessWidget {
  const _BestRunStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.sceneTheme,
    required this.familyColors,
  });

  final IconData icon;
  final String label;
  final String value;
  final ArenaSceneTheme sceneTheme;
  final List<Color> familyColors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            sceneTheme.highlight.withValues(alpha: 0.14),
            sceneTheme.backgroundBottom.withValues(alpha: 0.32),
          ],
        ),
        border: Border.all(color: familyColors[1].withValues(alpha: 0.16)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: familyColors[1].withValues(alpha: 0.9)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: familyColors[1],
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({
    required this.session,
    required this.sceneTheme,
    required this.familyColors,
  });

  final GameSessionModel session;
  final ArenaSceneTheme sceneTheme;
  final List<Color> familyColors;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columnWidth = (constraints.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _StatChip(
              width: columnWidth,
              label: 'Temps',
              value: '${session.durationSeconds}s',
              sceneTheme: sceneTheme,
              familyColors: familyColors,
            ),
            _StatChip(
              width: columnWidth,
              label: 'Finition',
              value: '${(session.playerCompletion * 100).round()}%',
              sceneTheme: sceneTheme,
              familyColors: familyColors,
            ),
            _StatChip(
              width: columnWidth,
              label: 'Meilleur combo',
              value: 'x${session.bestCombo}',
              sceneTheme: sceneTheme,
              familyColors: familyColors,
            ),
            _StatChip(
              width: columnWidth,
              label: 'Score',
              value: '${session.score}',
              sceneTheme: sceneTheme,
              familyColors: familyColors,
            ),
          ],
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.width,
    required this.label,
    required this.value,
    required this.sceneTheme,
    required this.familyColors,
  });

  final double width;
  final String label;
  final String value;
  final ArenaSceneTheme sceneTheme;
  final List<Color> familyColors;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              sceneTheme.highlight.withValues(alpha: 0.12),
              sceneTheme.backgroundBottom.withValues(alpha: 0.3),
            ],
          ),
          border: Border.all(color: familyColors[2].withValues(alpha: 0.14)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
                height: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StarsCard extends StatelessWidget {
  const _StarsCard({
    required this.stars,
    required this.levelLabel,
    required this.sceneTheme,
    required this.familyColors,
  });

  final int stars;
  final String levelLabel;
  final ArenaSceneTheme sceneTheme;
  final List<Color> familyColors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            familyColors[1].withValues(alpha: 0.14),
            sceneTheme.backgroundBottom.withValues(alpha: 0.26),
          ],
        ),
        border: Border.all(color: familyColors[1].withValues(alpha: 0.18)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var index = 0; index < 3; index++)
                Padding(
                  padding: EdgeInsets.only(right: index == 2 ? 0 : 8),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 0,
                      end: index < stars ? 1 : 0.35,
                    ),
                    duration: Duration(milliseconds: 550 + (index * 220)),
                    curve: Curves.elasticOut,
                    builder: (context, value, child) {
                      final earned = index < stars;
                      return Transform.scale(
                        scale: 0.82 + (value * 0.18),
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: earned
                                  ? [
                                      AppTheme.gold.withValues(
                                        alpha: 0.34 * value,
                                      ),
                                      Colors.transparent,
                                    ]
                                  : [
                                      Colors.white.withValues(alpha: 0.04),
                                      Colors.transparent,
                                    ],
                            ),
                            boxShadow: earned
                                ? [
                                    BoxShadow(
                                      color: AppTheme.gold.withValues(
                                        alpha: 0.24 * value,
                                      ),
                                      blurRadius: 18,
                                      spreadRadius: 2,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Icon(
                            earned
                                ? Icons.star_rounded
                                : Icons.star_border_rounded,
                            size: 29,
                            color: earned
                                ? Color.lerp(
                                    familyColors[0],
                                    familyColors[1],
                                    value,
                                  )
                                : Colors.white.withValues(alpha: 0.34),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            stars == 0 ? 'Objectif non valide' : levelLabel,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: familyColors[1],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            stars == 0
                ? 'Aucune etoile debloquee sur cette manche.'
                : '$stars etoile${stars > 1 ? 's' : ''} debloquee${stars > 1 ? 's' : ''} pour cette arene.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.textMuted,
              height: 1.15,
            ),
          ),
        ],
      ),
    );
  }
}
