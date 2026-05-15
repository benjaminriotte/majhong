import 'package:flutter/material.dart';

import '../../../../theme/app_theme.dart';
import '../../../core/widgets/arena_shell.dart';
import '../../../core/models/arena_scene_theme.dart';

class HudBar extends StatelessWidget {
  const HudBar({
    super.key,
    required this.score,
    required this.combo,
    required this.currentLevelLabel,
    required this.currentLevelHint,
    required this.remainingSeconds,
    required this.timerProgress,
    required this.isFinalWindow,
    required this.targetScore,
    required this.targetProgress,
    required this.pressureLabel,
    required this.focusHint,
    required this.sceneTheme,
    required this.familyColors,
  });

  final int score;
  final int combo;
  final String currentLevelLabel;
  final String currentLevelHint;
  final int remainingSeconds;
  final double timerProgress;
  final bool isFinalWindow;
  final int targetScore;
  final double targetProgress;
  final String pressureLabel;
  final String focusHint;
  final ArenaSceneTheme sceneTheme;
  final List<Color> familyColors;

  String get _formattedRemaining {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            sceneTheme.backgroundMid.withValues(alpha: 0.88),
            sceneTheme.backgroundBottom.withValues(alpha: 0.94),
          ],
        ),
        border: Border.all(
          color: familyColors[1].withValues(alpha: 0.22),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: sceneTheme.glow.withValues(alpha: 0.16),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _MetricPill(
                label: 'Score',
                value: '$score',
                accent: familyColors.isNotEmpty ? familyColors[2] : AppTheme.accent,
                sceneTheme: sceneTheme,
              ),
              const SizedBox(width: 8),
              _MetricPill(
                label: 'Combo',
                value: 'x$combo',
                accent: familyColors.length > 1 ? familyColors[1] : AppTheme.warning,
                sceneTheme: sceneTheme,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _PremiumTimerBar(
                  currentLevelLabel: currentLevelLabel,
                  value: timerProgress,
                  isFinalWindow: isFinalWindow,
                  formattedRemaining: _formattedRemaining,
                  sceneTheme: sceneTheme,
                  familyColors: familyColors,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PremiumTimerBar extends StatelessWidget {
  const _PremiumTimerBar({
    required this.currentLevelLabel,
    required this.value,
    required this.isFinalWindow,
    required this.formattedRemaining,
    required this.sceneTheme,
    required this.familyColors,
  });

  final String currentLevelLabel;
  final double value;
  final bool isFinalWindow;
  final String formattedRemaining;
  final ArenaSceneTheme sceneTheme;
  final List<Color> familyColors;

  @override
  Widget build(BuildContext context) {
    final clampedValue = value.clamp(0.0, 1.0);
    final fillColors = isFinalWindow
        ? const [Color(0xFFF0C18E), Color(0xFFD08C52), Color(0xFFC85B5A)]
        : [
            familyColors.length > 2 ? familyColors[2] : const Color(0xFFE7D59C),
            familyColors.length > 1 ? familyColors[1] : const Color(0xFF9CCB8D),
            familyColors.isNotEmpty ? familyColors[0] : const Color(0xFF7BAA8B),
          ];

    return Container(
      height: 34,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            sceneTheme.backgroundMid.withValues(alpha: 0.92),
            sceneTheme.backgroundBottom.withValues(alpha: 0.96),
          ],
        ),
        border: Border.all(
          color: familyColors.length > 2
              ? familyColors[2].withValues(alpha: 0.5)
              : const Color(0x66E7D2A0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.26),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: sceneTheme.glow.withValues(alpha: 0.22),
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.08),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.12),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(3, 4, 3, 3),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      sceneTheme.backgroundTop.withValues(alpha: 0.92),
                      sceneTheme.backgroundBottom.withValues(alpha: 0.98),
                    ],
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Colors.white.withValues(alpha: 0.025),
                                  Colors.transparent,
                                  Colors.white.withValues(alpha: 0.015),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Row(
                            children: List.generate(
                              28,
                              (index) => Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(
                                    right: index == 27 ? 0 : 1,
                                    top: 5,
                                    bottom: 5,
                                  ),
                                  color: Colors.white.withValues(alpha: 0.025),
                                ),
                              ),
                            ),
                          ),
                        ),
                        TweenAnimationBuilder<double>(
                          key: ValueKey(formattedRemaining),
                          tween: Tween<double>(
                            begin: (clampedValue + (1 / 90)).clamp(0.0, 1.0),
                            end: clampedValue,
                          ),
                          duration: const Duration(milliseconds: 980),
                          curve: Curves.linear,
                          builder: (context, animatedValue, child) {
                            final width = constraints.maxWidth * animatedValue;
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                width: width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(999),
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: fillColors,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: fillColors.last.withValues(
                                        alpha: 0.34,
                                      ),
                                      blurRadius: 14,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    currentLevelLabel,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.96),
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.2,
                      shadows: const [
                        Shadow(
                          color: Color(0x66000000),
                          blurRadius: 6,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    formattedRemaining,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({
    required this.label,
    required this.value,
    this.accent = AppTheme.accent,
    this.sceneTheme = ArenaShell.defaultSceneTheme,
  });

  final String label;
  final String value;
  final Color accent;
  final ArenaSceneTheme sceneTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            sceneTheme.highlight.withValues(alpha: 0.14),
            sceneTheme.backgroundBottom.withValues(alpha: 0.5),
          ],
        ),
        border: Border.all(color: accent.withValues(alpha: 0.22)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppTheme.textMuted),
          ),
          const SizedBox(height: 1),
          Text(
            value,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}
