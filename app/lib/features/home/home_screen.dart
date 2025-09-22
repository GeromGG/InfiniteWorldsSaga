import 'package:flutter/material.dart';
import 'package:infinite_worlds_saga/core/models/game_config.dart';
import 'package:infinite_worlds_saga/features/settings/settings_screen.dart';
import 'package:infinite_worlds_saga/features/world/create_world_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('InfiniteWorldsSaga')),
      body: Center(
        child: Wrap(
          spacing: 12,
          children: [
            FilledButton(
              onPressed: () async {
                final config = await Navigator.of(context).push<GameConfig?>(
                  MaterialPageRoute<GameConfig?>(builder: (_) => const CreateWorldScreen()),
                );
                if (context.mounted && config != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Мир создан (черновик настроек).')),
                  );
                }
              },
              child: const Text('Создать мир'),
            ),
            OutlinedButton(
              onPressed: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
                );
              },
              child: const Text('Настройки'),
            ),
          ],
        ),
      ),
    );
  }
}
