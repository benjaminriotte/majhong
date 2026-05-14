import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/arena_shell.dart';
import '../../../theme/app_theme.dart';
import '../controllers/player_progress_controller.dart';

class ProgressionScreen extends StatelessWidget {
  const ProgressionScreen({super.key});

  static const routeName = '/progression';

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<PlayerProgressController>().profile;
    return Scaffold(
      appBar: AppBar(title: const Text('Progression')),
      body: ArenaShell(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            FrostCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Niveau joueur ${profile.playerLevel}',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ligue actuelle : ${profile.league}',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppTheme.textMuted),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: AppTheme.gold.withValues(alpha: 0.12),
                    ),
                    child: Text(
                      profile.league,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppTheme.gold,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _MetricBlock(
                    title: 'Meilleur score',
                    value: '${profile.bestScore}',
                    accent: AppTheme.accent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MetricBlock(
                    title: 'Meilleure série',
                    value: '${profile.bestStreak}',
                    accent: AppTheme.highlight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _MetricBlock(
                    title: 'Parties',
                    value: '${profile.gamesPlayed}',
                    accent: AppTheme.plum,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MetricBlock(
                    title: 'Taux de victoire',
                    value: '${(profile.winRate * 100).round()}%',
                    accent: AppTheme.gold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _WideMetric(
              title: 'Score moyen',
              value: profile.averageScore.toStringAsFixed(0),
            ),
            _WideMetric(
              title: 'Durée moyenne',
              value: '${profile.averageTime.toStringAsFixed(0)} s',
            ),
            _WideMetric(
              title: 'Précision moyenne',
              value: '${(profile.averagePrecision * 100).toStringAsFixed(0)}%',
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricBlock extends StatelessWidget {
  const _MetricBlock({
    required this.title,
    required this.value,
    required this.accent,
  });

  final String title;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppTheme.textMuted),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: accent,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _WideMetric extends StatelessWidget {
  const _WideMetric({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppTheme.textMuted),
            ),
          ),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
