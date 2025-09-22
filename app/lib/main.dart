import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';
import 'core/services/settings_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = SettingsStorageService();
  final themeMode = await settings.loadThemeMode();
  runApp(InfiniteWorldsApp(initialThemeMode: themeMode));
}

class InfiniteWorldsApp extends StatelessWidget {
  final ThemeMode initialThemeMode;
  const InfiniteWorldsApp({super.key, this.initialThemeMode = ThemeMode.system});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InfiniteWorldsSaga',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      themeMode: initialThemeMode,
      home: const HomeScreen(),
    );
  }
}


