import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/arena_shell.dart';
import '../../../services/audio_service.dart';
import '../../../theme/app_theme.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsController>();
    final audio = context.watch<AudioService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Parametres')),
      body: ArenaShell(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _SettingsSwitchTile(
              title: 'Retour haptique',
              subtitle:
                  'Active les vibrations sur les paires, les erreurs et les melanges.',
              value: settings.hapticsEnabled,
              onChanged: settings.setHapticsEnabled,
            ),
            _SettingsSwitchTile(
              title: 'Effets sonores',
              subtitle:
                  'Active les clics ASMR, carillons de validation et accents de combo depuis les assets premium actifs en v3/v4.',
              value: settings.soundEffectsEnabled,
              onChanged: settings.setSoundEffectsEnabled,
            ),
            _SettingsSwitchTile(
              title: 'Musique de fond',
              subtitle:
                  'Lit la piste zen lo-fi depuis assets/audio/music/zen_lofi_loop_active_v3.mp3.',
              value: settings.ambientAudioEnabled,
              onChanged: settings.setAmbientAudioEnabled,
            ),
            _SettingsSwitchTile(
              title: 'Mute global',
              subtitle:
                  'Coupe musique et effets sans toucher a vos volumes enregistres.',
              value: audio.muted,
              onChanged: audio.setMuted,
            ),
            _SettingsSliderTile(
              title: 'Volume musique',
              subtitle:
                  'Regle la bande sonore de fond sans couvrir les effets.',
              value: audio.musicVolume,
              onChanged: audio.setMusicVolume,
            ),
            _SettingsSliderTile(
              title: 'Volume effets',
              subtitle:
                  'Controle les clics de tuiles, les carillons et les erreurs douces.',
              value: audio.sfxVolume,
              onChanged: audio.setSfxVolume,
            ),
            _SettingsActionTile(
              title: 'Tester son',
              subtitle:
                  'Joue un mini parcours UI et gameplay pour verifier le nouveau mix premium.',
              actionLabel: 'Tester',
              onPressed: () async {
                await audio.playMenuTap();
                await Future<void>.delayed(const Duration(milliseconds: 110));
                await audio.playTileSelect(gain: 0.9);
                await Future<void>.delayed(const Duration(milliseconds: 110));
                await audio.playTileMatch(gain: 0.92);
                await Future<void>.delayed(const Duration(milliseconds: 95));
                await audio.playCombo(gain: 0.84);
                await Future<void>.delayed(const Duration(milliseconds: 120));
                unawaited(audio.playInvalidMove(gain: 0.82));
              },
            ),
            _SettingsSwitchTile(
              title: 'Animations de suppression',
              subtitle:
                  'Affiche le deplacement des tuiles vers le centre avant leur retrait.',
              value: settings.removalAnimationsEnabled,
              onChanged: settings.setRemovalAnimationsEnabled,
            ),
            _SettingsSwitchTile(
              title: 'Demarrage immediat',
              subtitle:
                  'Lance la partie sans compte a rebours initial de 3 secondes.',
              value: settings.skipCountdownEnabled,
              onChanged: settings.setSkipCountdownEnabled,
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsSliderTile extends StatelessWidget {
  const _SettingsSliderTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final double value;
  final Future<void> Function(double value) onChanged;

  @override
  Widget build(BuildContext context) {
    final percentage = (value * 100).round();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
              Text(
                '$percentage%',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.textMuted,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textMuted,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          Slider(
            value: value,
            onChanged: (nextValue) {
              unawaited(onChanged(nextValue));
            },
          ),
        ],
      ),
    );
  }
}

class _SettingsActionTile extends StatelessWidget {
  const _SettingsActionTile({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onPressed,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final Future<void> Function() onPressed;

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textMuted,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          FilledButton.tonal(
            onPressed: () async {
              await onPressed();
            },
            child: Text(actionLabel),
          ),
        ],
      ),
    );
  }
}

class _SettingsSwitchTile extends StatelessWidget {
  const _SettingsSwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final Future<void> Function(bool value) onChanged;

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textMuted,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch.adaptive(
            value: value,
            onChanged: (nextValue) async {
              await onChanged(nextValue);
            },
          ),
        ],
      ),
    );
  }
}
