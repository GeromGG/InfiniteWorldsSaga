import 'package:flutter/material.dart';
import 'package:infinite_worlds_saga/core/services/secure_storage_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _openAiController = TextEditingController();
  final _openRouterController = TextEditingController();
  final _storage = SecureStorageService();
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadKeys();
  }

  Future<void> _loadKeys() async {
    final openai = await _storage.readKey(SecureStorageService.keyOpenAI) ?? '';
    final openrouter = await _storage.readKey(SecureStorageService.keyOpenRouter) ?? '';
    if (!mounted) return;
    setState(() {
      _openAiController.text = openai;
      _openRouterController.text = openrouter;
      _loading = false;
    });
  }

  String? _validateKey(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null; // ключ необязателен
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
        await _storage.deleteKey(SecureStorageService.keyOpenAI);
      } else {
        await _storage.saveKey(SecureStorageService.keyOpenAI, openai);
      }
      if (openrouter.isEmpty) {
        await _storage.deleteKey(SecureStorageService.keyOpenRouter);
      } else {
        await _storage.saveKey(SecureStorageService.keyOpenRouter, openrouter);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Сохранено')),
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
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _openAiController,
                decoration: const InputDecoration(
                  labelText: 'OpenAI API Key',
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
                decoration: const InputDecoration(
                  labelText: 'OpenRouter API Key',
                  hintText: 'sk-or-v1-... или ...',
                ),
                validator: _validateKey,
                obscureText: true,
                enableSuggestions: false,
                autocorrect: false,
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: _saving ? null : _save,
                icon: _saving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save),
                label: const Text('Сохранить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
