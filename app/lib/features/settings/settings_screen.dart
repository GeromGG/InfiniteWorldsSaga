import 'package:flutter/material.dart';
import 'package:infinite_worlds_saga/core/services/secure_storage_service.dart';
import 'package:infinite_worlds_saga/core/services/settings_storage_service.dart';
import 'package:infinite_worlds_saga/l10n/app_localizations.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _openAiController = TextEditingController();
  final _openRouterController = TextEditingController();
  final _secure = SecureStorageService();
  final _settings = SettingsStorageService();
  bool _loading = true;
  bool _saving = false;
  ThemeMode _themeMode = ThemeMode.system;
  String _language = 'ru';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final openai = await _secure.readKey(SecureStorageService.keyOpenAI) ?? '';
    final openrouter =
        await _secure.readKey(SecureStorageService.keyOpenRouter) ?? '';
    final theme = await _settings.loadThemeMode();
    final lang = await _settings.loadLanguageCode();
    if (!mounted) return;
    setState(() {
      _openAiController.text = openai;
      _openRouterController.text = openrouter;
      _themeMode = theme;
      _language = lang;
      _loading = false;
    });
  }

  String? _validateKey(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    if (v.length < 10) return 'Слишком короткий ключ';
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final openai = _openAiController.text.trim();
      final openrouter = _openRouterController.text.trim();
      if (openai.isEmpty) {
        await _secure.deleteKey(SecureStorageService.keyOpenAI);
      } else {
        await _secure.saveKey(SecureStorageService.keyOpenAI, openai);
      }
      if (openrouter.isEmpty) {
        await _secure.deleteKey(SecureStorageService.keyOpenRouter);
      } else {
        await _secure.saveKey(SecureStorageService.keyOpenRouter, openrouter);
      }
      await _settings.saveThemeMode(_themeMode);
      await _settings.saveLanguageCode(_language);
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n?.commonSaved ?? 'Saved')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _openAiController.dispose();
    _openRouterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n?.settingsTitle ?? 'Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text(l10n?.settingsApiKeys ?? 'API Keys',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _openAiController,
                decoration: InputDecoration(
                  labelText: l10n?.settingsOpenAI ?? 'OpenAI API Key',
                  hintText: 'sk-... или ...',
                ),
                validator: _validateKey,
                obscureText: true,
                enableSuggestions: false,
                autocorrect: false,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _openRouterController,
                decoration: InputDecoration(
                  labelText: l10n?.settingsOpenRouter ?? 'OpenRouter API Key',
                  hintText: 'sk-or-v1-... или ...',
                ),
                validator: _validateKey,
                obscureText: true,
                enableSuggestions: false,
                autocorrect: false,
              ),
              const Divider(height: 32),
              Text(l10n?.settingsAppearance ?? 'Appearance',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<ThemeMode>(
                value: _themeMode,
                decoration:
                    InputDecoration(labelText: l10n?.settingsTheme ?? 'Theme'),
                items: const [
                  DropdownMenuItem(
                      value: ThemeMode.system, child: Text('Системная')),
                  DropdownMenuItem(
                      value: ThemeMode.light, child: Text('Светлая')),
                  DropdownMenuItem(
                      value: ThemeMode.dark, child: Text('Тёмная')),
                ],
                onChanged: (v) =>
                    setState(() => _themeMode = v ?? ThemeMode.system),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _language,
                decoration: InputDecoration(
                    labelText: l10n?.settingsLanguage ?? 'Language'),
                items: const [
                  DropdownMenuItem(value: 'ru', child: Text('Русский')),
                  DropdownMenuItem(value: 'en', child: Text('English')),
                ],
                onChanged: (v) => setState(() => _language = v ?? 'ru'),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: _saving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.save),
                label: Text(l10n?.commonSaved ?? 'Saved'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
