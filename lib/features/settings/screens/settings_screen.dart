import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/arena_shell.dart';
import '../../../theme/app_theme.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsController>();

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
