import 'package:flutter/material.dart';
import 'features/settings/settings_screen.dart';

void main() {
  runApp(const InfiniteWorldsApp());
}

class InfiniteWorldsApp extends StatelessWidget {
  const InfiniteWorldsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InfiniteWorldsSaga',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const SettingsScreen(),
    );
  }
}


