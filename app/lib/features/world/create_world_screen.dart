import 'package:flutter/material.dart';
import 'package:infinite_worlds_saga/core/models/features.dart';
import 'package:infinite_worlds_saga/core/models/game_config.dart';
import 'package:infinite_worlds_saga/core/services/config_storage_service.dart';
import 'package:infinite_worlds_saga/l10n/app_localizations.dart';

class CreateWorldScreen extends StatefulWidget {
  const CreateWorldScreen({super.key});

  @override
  State<CreateWorldScreen> createState() => _CreateWorldScreenState();
}

class _CreateWorldScreenState extends State<CreateWorldScreen> {
  late Features _features;
  String _genre = 'fantasy';
  String _style = 'heroic';
  String _magic = 'mid';
  final _storage = ConfigStorageService();

  @override
  void initState() {
    super.initState();
    _features = Features.defaults();
  }

  void _applyPreset(String preset) {
    setState(() {
      switch (preset) {
        case 'book':
          _features = const Features(
            combatEnabled: false,
            combatMode: 'off',
            inventoryMode: 'off',
            attributesEnabled: false,
            diceVisibility: 'off',
            economyMode: 'off',
            craftingEnabled: false,
            survivalEnabled: false,
            deathModel: 'story_fail',
            factionsEnabled: true,
            moralityMode: 'off',
            stealthEnabled: false,
            travelMode: 'abstract',
            socialSim: 'summary',
            globalSim: 'off',
          );
          break;
        case 'adventure':
          _features = const Features(
            combatEnabled: true,
            combatMode: 'turn_based',
            inventoryMode: 'light',
            attributesEnabled: true,
            diceVisibility: 'hidden',
            economyMode: 'stable',
            craftingEnabled: false,
            survivalEnabled: false,
            deathModel: 'injuries',
            factionsEnabled: true,
            moralityMode: 'off',
            stealthEnabled: true,
            travelMode: 'abstract',
            socialSim: 'summary',
            globalSim: 'rare',
          );
          break;
        case 'survival':
          _features = const Features(
            combatEnabled: true,
            combatMode: 'turn_based',
            inventoryMode: 'full',
            attributesEnabled: true,
            diceVisibility: 'visible',
            economyMode: 'realistic',
            craftingEnabled: true,
            survivalEnabled: true,
            deathModel: 'injuries',
            factionsEnabled: true,
            moralityMode: 'soft',
            stealthEnabled: true,
            travelMode: 'detailed',
            socialSim: 'summary',
            globalSim: 'rare',
          );
          break;
        case 'hard_sim':
          _features = const Features(
            combatEnabled: true,
            combatMode: 'turn_based',
            inventoryMode: 'full',
            attributesEnabled: true,
            diceVisibility: 'visible',
            economyMode: 'crisis',
            craftingEnabled: true,
            survivalEnabled: true,
            deathModel: 'permadeath',
            factionsEnabled: true,
            moralityMode: 'strict',
            stealthEnabled: true,
            travelMode: 'detailed',
            socialSim: 'detailed',
            globalSim: 'active',
          );
          break;
      }
    });
  }

  void _toggleBool(String field, bool value) {
    setState(() {
      _features = Features(
        combatEnabled:
            field == 'combatEnabled' ? value : _features.combatEnabled,
        combatMode: _features.combatMode,
        inventoryMode: _features.inventoryMode,
        attributesEnabled:
            field == 'attributesEnabled' ? value : _features.attributesEnabled,
        diceVisibility: _features.diceVisibility,
        economyMode: _features.economyMode,
        craftingEnabled:
            field == 'craftingEnabled' ? value : _features.craftingEnabled,
        survivalEnabled:
            field == 'survivalEnabled' ? value : _features.survivalEnabled,
        deathModel: _features.deathModel,
        factionsEnabled:
            field == 'factionsEnabled' ? value : _features.factionsEnabled,
        moralityMode: _features.moralityMode,
        stealthEnabled:
            field == 'stealthEnabled' ? value : _features.stealthEnabled,
        travelMode: _features.travelMode,
        socialSim: _features.socialSim,
        globalSim: _features.globalSim,
      );
    });
  }

  void _setEnum(String field, String value) {
    setState(() {
      _features = Features(
        combatEnabled: _features.combatEnabled,
        combatMode: field == 'combatMode' ? value : _features.combatMode,
        inventoryMode:
            field == 'inventoryMode' ? value : _features.inventoryMode,
        attributesEnabled: _features.attributesEnabled,
        diceVisibility:
            field == 'diceVisibility' ? value : _features.diceVisibility,
        economyMode: field == 'economyMode' ? value : _features.economyMode,
        craftingEnabled: _features.craftingEnabled,
        survivalEnabled: _features.survivalEnabled,
        deathModel: field == 'deathModel' ? value : _features.deathModel,
        factionsEnabled: _features.factionsEnabled,
        moralityMode: field == 'moralityMode' ? value : _features.moralityMode,
        stealthEnabled: _features.stealthEnabled,
        travelMode: field == 'travelMode' ? value : _features.travelMode,
        socialSim: field == 'socialSim' ? value : _features.socialSim,
        globalSim: field == 'globalSim' ? value : _features.globalSim,
      );
    });
  }

  Future<void> _create() async {
    final config = GameConfig(
      genre: _genre,
      style: _style,
      magicOrTechLevel: _magic,
      language: 'ru-RU',
      features: _features,
    );
    await _storage.save(config);
    if (!mounted) return;
    Navigator.of(context).pop(config);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = l10n?.worldTitle ?? 'Create World';
    final presetBook = l10n?.worldPresetBook ?? 'Book';
    final presetAdventure = l10n?.worldPresetAdventure ?? 'Adventure';
    final presetSurvival = l10n?.worldPresetSurvival ?? 'Survival';
    final presetHardSim = l10n?.worldPresetHardSim ?? 'Hard-sim';
    final labelGenre = l10n?.worldGenre ?? 'Genre';
    final labelStyle = l10n?.worldStyle ?? 'Style';
    final labelMagic = l10n?.worldMagic ?? 'Magic/Tech';
    final labelCombat = l10n?.worldCombat ?? 'Combat';
    final labelCombatMode = l10n?.worldCombatMode ?? 'Combat mode';
    final labelInventory = l10n?.worldInventory ?? 'Inventory';
    final labelAttributes = l10n?.worldAttributes ?? 'Attributes/Skills';
    final labelDice = l10n?.worldDice ?? 'Dice';
    final labelEconomy = l10n?.worldEconomy ?? 'Economy';
    final labelCrafting = l10n?.worldCrafting ?? 'Crafting/Repair';
    final labelSurvival = l10n?.worldSurvival ?? 'Survival';
    final labelDeath = l10n?.worldDeath ?? 'Death';
    final labelFactions = l10n?.worldFactions ?? 'Factions';
    final labelMorality = l10n?.worldMorality ?? 'Morality/Law';
    final labelStealth = l10n?.worldStealth ?? 'Stealth';
    final labelTravel = l10n?.worldTravel ?? 'Travel/Map';
    final labelSocialSim = l10n?.worldSocialSim ?? 'Social simulation';
    final labelGlobalSim = l10n?.worldGlobalSim ?? 'Global events';
    final labelCreate = l10n?.worldCreate ?? 'Create world';
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            children: [
              OutlinedButton(
                  onPressed: () => _applyPreset('book'),
                  child: Text(presetBook)),
              OutlinedButton(
                  onPressed: () => _applyPreset('adventure'),
                  child: Text(presetAdventure)),
              OutlinedButton(
                  onPressed: () => _applyPreset('survival'),
                  child: Text(presetSurvival)),
              OutlinedButton(
                  onPressed: () => _applyPreset('hard_sim'),
                  child: Text(presetHardSim)),
            ],
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _genre,
            decoration: InputDecoration(labelText: labelGenre),
            items: const [
              DropdownMenuItem(value: 'fantasy', child: Text('Фэнтези')),
              DropdownMenuItem(value: 'cyberpunk', child: Text('Киберпанк')),
              DropdownMenuItem(
                  value: 'sci-fi', child: Text('Научная фантастика')),
            ],
            onChanged: (v) => setState(() => _genre = v ?? 'fantasy'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _style,
            decoration: InputDecoration(labelText: labelStyle),
            items: const [
              DropdownMenuItem(value: 'heroic', child: Text('Героический')),
              DropdownMenuItem(value: 'grimdark', child: Text('Гримдарк')),
            ],
            onChanged: (v) => setState(() => _style = v ?? 'heroic'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _magic,
            decoration: InputDecoration(labelText: labelMagic),
            items: const [
              DropdownMenuItem(value: 'none', child: Text('Нет')),
              DropdownMenuItem(value: 'low', child: Text('Низкий')),
              DropdownMenuItem(value: 'mid', child: Text('Средний')),
              DropdownMenuItem(value: 'high', child: Text('Высокий')),
            ],
            onChanged: (v) => setState(() => _magic = v ?? 'mid'),
          ),
          const Divider(height: 32),
          SwitchListTile(
            title: Text(labelCombat),
            value: _features.combatEnabled,
            onChanged: (v) => _toggleBool('combatEnabled', v),
          ),
          if (_features.combatEnabled)
            DropdownButtonFormField<String>(
              value: _features.combatMode,
              decoration: InputDecoration(labelText: labelCombatMode),
              items: const [
                DropdownMenuItem(value: 'turn_based', child: Text('Пошаговый')),
                DropdownMenuItem(
                    value: 'real_time_lite',
                    child: Text('Облегчённый реал-тайм')),
              ],
              onChanged: (v) => _setEnum('combatMode', v ?? 'turn_based'),
            ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _features.inventoryMode,
            decoration: InputDecoration(labelText: labelInventory),
            items: const [
              DropdownMenuItem(value: 'off', child: Text('Выкл')),
              DropdownMenuItem(value: 'light', child: Text('Лёгкий')),
              DropdownMenuItem(value: 'full', child: Text('Полный')),
            ],
            onChanged: (v) => _setEnum('inventoryMode', v ?? 'light'),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: Text(labelAttributes),
            value: _features.attributesEnabled,
            onChanged: (v) => _toggleBool('attributesEnabled', v),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _features.diceVisibility,
            decoration: InputDecoration(labelText: labelDice),
            items: const [
              DropdownMenuItem(value: 'off', child: Text('Выкл')),
              DropdownMenuItem(value: 'hidden', child: Text('Скрытые')),
              DropdownMenuItem(value: 'visible', child: Text('Видимые')),
            ],
            onChanged: (v) => _setEnum('diceVisibility', v ?? 'hidden'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _features.economyMode,
            decoration: InputDecoration(labelText: labelEconomy),
            items: const [
              DropdownMenuItem(value: 'off', child: Text('Выкл')),
              DropdownMenuItem(value: 'stable', child: Text('Стабильная')),
              DropdownMenuItem(value: 'realistic', child: Text('Реалистичная')),
              DropdownMenuItem(value: 'crisis', child: Text('Кризисная')),
            ],
            onChanged: (v) => _setEnum('economyMode', v ?? 'stable'),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: Text(labelCrafting),
            value: _features.craftingEnabled,
            onChanged: (v) => _toggleBool('craftingEnabled', v),
          ),
          SwitchListTile(
            title: Text(labelSurvival),
            value: _features.survivalEnabled,
            onChanged: (v) => _toggleBool('survivalEnabled', v),
          ),
          DropdownButtonFormField<String>(
            value: _features.deathModel,
            decoration: InputDecoration(labelText: labelDeath),
            items: const [
              DropdownMenuItem(
                  value: 'story_fail', child: Text('Провал сцены')),
              DropdownMenuItem(value: 'injuries', child: Text('Травмы')),
              DropdownMenuItem(
                  value: 'permadeath', child: Text('Перманентная')),
            ],
            onChanged: (v) => _setEnum('deathModel', v ?? 'injuries'),
          ),
          SwitchListTile(
            title: Text(labelFactions),
            value: _features.factionsEnabled,
            onChanged: (v) => _toggleBool('factionsEnabled', v),
          ),
          DropdownButtonFormField<String>(
            value: _features.moralityMode,
            decoration: InputDecoration(labelText: labelMorality),
            items: const [
              DropdownMenuItem(value: 'off', child: Text('Выкл')),
              DropdownMenuItem(value: 'soft', child: Text('Мягкая')),
              DropdownMenuItem(value: 'strict', child: Text('Строгая')),
            ],
            onChanged: (v) => _setEnum('moralityMode', v ?? 'off'),
          ),
          SwitchListTile(
            title: Text(labelStealth),
            value: _features.stealthEnabled,
            onChanged: (v) => _toggleBool('stealthEnabled', v),
          ),
          DropdownButtonFormField<String>(
            value: _features.travelMode,
            decoration: InputDecoration(labelText: labelTravel),
            items: const [
              DropdownMenuItem(value: 'off', child: Text('Выкл')),
              DropdownMenuItem(value: 'abstract', child: Text('Абстрактные')),
              DropdownMenuItem(value: 'detailed', child: Text('Детальные')),
            ],
            onChanged: (v) => _setEnum('travelMode', v ?? 'abstract'),
          ),
          DropdownButtonFormField<String>(
            value: _features.socialSim,
            decoration: InputDecoration(labelText: labelSocialSim),
            items: const [
              DropdownMenuItem(value: 'off', child: Text('Выкл')),
              DropdownMenuItem(value: 'summary', child: Text('Сводка')),
              DropdownMenuItem(value: 'detailed', child: Text('Детальная')),
            ],
            onChanged: (v) => _setEnum('socialSim', v ?? 'summary'),
          ),
          DropdownButtonFormField<String>(
            value: _features.globalSim,
            decoration: InputDecoration(labelText: labelGlobalSim),
            items: const [
              DropdownMenuItem(value: 'off', child: Text('Выкл')),
              DropdownMenuItem(value: 'rare', child: Text('Редкие')),
              DropdownMenuItem(
                  value: 'active', child: Text('Активная симуляция')),
            ],
            onChanged: (v) => _setEnum('globalSim', v ?? 'rare'),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _create,
            icon: const Icon(Icons.check),
            label: Text(labelCreate),
          ),
        ],
      ),
    );
  }
}
