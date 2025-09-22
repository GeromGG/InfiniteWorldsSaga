import 'package:flutter/material.dart';
import 'package:infinite_worlds_saga/core/models/game_config.dart';
import 'package:infinite_worlds_saga/features/settings/settings_screen.dart';
import 'package:infinite_worlds_saga/features/world/create_world_screen.dart';
import 'package:infinite_worlds_saga/l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = l10n?.appTitle ?? 'InfiniteWorldsSaga';
    final createWorld = l10n?.homeCreateWorld ?? 'Create World';
    final settings = l10n?.homeSettings ?? 'Settings';
    final saved = l10n?.commonSaved ?? 'Saved';
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Wrap(
          spacing: 12,
          children: [
            FilledButton(
              onPressed: () async {
                final config = await Navigator.of(context).push<GameConfig?>(
                  MaterialPageRoute<GameConfig?>(
                      builder: (_) => const CreateWorldScreen()),
                );
                if (context.mounted && config != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(saved)),
                  );
                }
              },
              child: Text(createWorld),
            ),
            OutlinedButton(
              onPressed: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                      builder: (_) => const SettingsScreen()),
                );
              },
              child: Text(settings),
            ),
          ],
        ),
      ),
    );
  }
}
