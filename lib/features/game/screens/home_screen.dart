import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../theme/app_theme.dart';
import '../../../core/widgets/arena_shell.dart';
import '../../progression/controllers/player_progress_controller.dart';
import '../../progression/screens/progression_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../controllers/game_controller.dart';
import '../models/board_arena_family.dart';
import 'board_family_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<PlayerProgressController>().profile;
    final gameController = context.watch<GameController>();

    return Scaffold(
      body: ArenaShell(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x338ED7A5), Color(0x11271C17)],
                    ),
                    border: Border.all(
                      color: AppTheme.gold.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    'Mahjong',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.gold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Arena Mahjong',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        'Session courte en solitaire',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, SettingsScreen.routeName),
                  icon: const Icon(Icons.tune_rounded),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF1E3022).withValues(alpha: 0.9),
                    const Color(0xFF18281D).withValues(alpha: 0.94),
                    const Color(0xFF243528).withValues(alpha: 0.86),
                  ],
                ),
                border: Border.all(
                  color: AppTheme.gold.withValues(alpha: 0.18),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.24),
                    blurRadius: 28,
                    offset: const Offset(0, 18),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Progression des etoiles',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Chaque arene se joue sur trois paliers de maitrise.',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: AppTheme.textMuted,
                                    height: 1.25,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0x338ED7A5), Color(0x11FFFFFF)],
                          ),
                          border: Border.all(
                            color: AppTheme.gold.withValues(alpha: 0.18),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Collection',
                              style: Theme.of(context).textTheme.labelMedium
                                  ?.copyWith(color: AppTheme.textMuted),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${profile.arenaStars.values.fold<int>(0, (a, b) => a + b)}*',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: AppTheme.gold,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _StarTierCard(
                          tier: '1',
                          level: 'Deb.',
                          accent: AppTheme.warning,
                          rules: const ['90s', '4 ind.', '3 mel.'],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StarTierCard(
                          tier: '2',
                          level: 'Std.',
                          accent: AppTheme.gold,
                          rules: const ['60s', '2 ind.', '2 mel.'],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StarTierCard(
                          tier: '3',
                          level: 'Mtr.',
                          accent: AppTheme.accent,
                          rules: const ['30s', '0 ind.', '1 mel.'],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _HeroMetric(
                    label: 'Ligue',
                    value: profile.league,
                    accent: AppTheme.gold,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _HeroMetric(
                    label: 'Record',
                    value: '${profile.bestScore}',
                    accent: AppTheme.accent,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _HeroMetric(
                    label: 'Serie',
                    value: '${profile.currentStreak}',
                    accent: AppTheme.highlight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Grandes familles',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  '10 mondes',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppTheme.textMuted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                const spacing = 10.0;
                final columnCount = constraints.maxWidth >= 900
                    ? 4
                    : constraints.maxWidth >= 620
                    ? 3
                    : constraints.maxWidth >= 340
                    ? 2
                    : 1;
                final itemWidth =
                    (constraints.maxWidth - (spacing * (columnCount - 1))) /
                    columnCount;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final family in BoardArenaFamilyCatalog.all)
                      SizedBox(
                        width: itemWidth,
                        child: _BoardArenaFamilyCard(
                          family: family,
                          unlockedStars: family.arenas.fold<int>(
                            0,
                            (value, arena) =>
                                value + (profile.arenaStars[arena.id] ?? 0),
                          ),
                          selectedArenaId: gameController.selectedBoardArena.id,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              BoardFamilyScreen.routeName,
                              arguments: family.id,
                            );
                          },
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: FrostCard(
                    padding: const EdgeInsets.all(14),
                    gradientColors: [
                      const Color(0xFF203528).withValues(alpha: 0.88),
                      const Color(0xFF14241B).withValues(alpha: 0.94),
                    ],
                    borderColor: AppTheme.accent.withValues(alpha: 0.18),
                    glowColor: AppTheme.accent,
                    child: _StatLine(
                      title: 'Taux de victoire',
                      value: '${(profile.winRate * 100).round()}%',
                      accent: AppTheme.accent,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: FrostCard(
                    padding: const EdgeInsets.all(14),
                    gradientColors: [
                      const Color(0xFF2B2740).withValues(alpha: 0.88),
                      const Color(0xFF171421).withValues(alpha: 0.94),
                    ],
                    borderColor: AppTheme.plum.withValues(alpha: 0.18),
                    glowColor: AppTheme.plum,
                    child: _StatLine(
                      title: 'Niveau joueur',
                      value: '${profile.playerLevel}',
                      accent: AppTheme.plum,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            FrostCard(
              padding: const EdgeInsets.all(16),
              gradientColors: [
                const Color(0xFF1A2A20).withValues(alpha: 0.9),
                const Color(0xFF111A15).withValues(alpha: 0.96),
              ],
              borderColor: AppTheme.gold.withValues(alpha: 0.16),
              glowColor: AppTheme.gold,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Statut local',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Le classement local reste actif avec vos percentiles, vos scores cibles et votre progression joueur.',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppTheme.textMuted,
                                height: 1.4,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      ProgressionScreen.routeName,
                    ),
                    child: const Text('Progression'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  const _HeroMetric({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x228ED7A5), Color(0x101C2B20)],
        ),
        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppTheme.textMuted),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              maxLines: 1,
              softWrap: false,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: accent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StarTierCard extends StatelessWidget {
  const _StarTierCard({
    required this.tier,
    required this.level,
    required this.accent,
    required this.rules,
  });

  final String tier;
  final String level;
  final Color accent;
  final List<String> rules;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.15),
            Colors.white.withValues(alpha: 0.03),
          ],
        ),
        border: Border.all(color: accent.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$tier*',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    level,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          for (var i = 0; i < rules.length; i++) ...[
            Text(
              rules[i],
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w600,
                height: 1.05,
              ),
            ),
            if (i != rules.length - 1) const SizedBox(height: 3),
          ],
        ],
      ),
    );
  }
}

class _BoardArenaFamilyCard extends StatelessWidget {
  const _BoardArenaFamilyCard({
    required this.family,
    required this.unlockedStars,
    required this.selectedArenaId,
    required this.onTap,
  });

  final BoardArenaFamily family;
  final int unlockedStars;
  final String selectedArenaId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final containsSelected = family.arenas.any(
      (arena) => arena.id == selectedArenaId,
    );
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              family.colors[0].withValues(alpha: containsSelected ? 0.62 : 0.46),
              family.colors[1].withValues(alpha: containsSelected ? 0.28 : 0.18),
              family.colors[2].withValues(alpha: 0.1),
            ],
          ),
          border: Border.all(
            color: containsSelected
                ? AppTheme.gold.withValues(alpha: 0.34)
                : Colors.white.withValues(alpha: 0.08),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.14),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 46,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    family.colors[0].withValues(alpha: 0.72),
                    family.colors[1].withValues(alpha: 0.46),
                    family.colors[2].withValues(alpha: 0.18),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Colors.white.withValues(alpha: 0.08),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: Colors.black.withValues(alpha: 0.16),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      child: Text(
                        family.sceneTheme.atmosphereLabel,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    family.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: family.colors[1].withValues(alpha: 0.16),
                  ),
                  child: Text(
                    '${family.arenas.length}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: family.colors[2],
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: containsSelected ? AppTheme.gold : AppTheme.textMuted,
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              family.subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textMuted,
                height: 1.1,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  Icon(
                    i == 0 && unlockedStars > 0
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    size: 13,
                    color: i == 0 && unlockedStars > 0
                        ? AppTheme.gold
                        : Colors.white.withValues(alpha: 0.22),
                  ),
                  if (i != 2) const SizedBox(width: 2),
                ],
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '$unlockedStars / 120 etoiles',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textMuted,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatLine extends StatelessWidget {
  const _StatLine({
    required this.title,
    required this.value,
    required this.accent,
  });

  final String title;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: AppTheme.textMuted),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: accent,
          ),
        ),
      ],
    );
  }
}
