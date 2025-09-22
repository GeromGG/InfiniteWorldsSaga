import 'package:flutter/foundation.dart';

@immutable
class Features {
  final bool combatEnabled;
  final String combatMode; // off | turn_based | real_time_lite
  final String inventoryMode; // off | light | full
  final bool attributesEnabled;
  final String diceVisibility; // off | hidden | visible
  final String economyMode; // off | stable | realistic | crisis
  final bool craftingEnabled;
  final bool survivalEnabled;
  final String deathModel; // story_fail | injuries | permadeath
  final bool factionsEnabled;
  final String moralityMode; // off | soft | strict
  final bool stealthEnabled;
  final String travelMode; // off | abstract | detailed
  final String socialSim; // off | summary | detailed
  final String globalSim; // off | rare | active

  const Features({
    required this.combatEnabled,
    required this.combatMode,
    required this.inventoryMode,
    required this.attributesEnabled,
    required this.diceVisibility,
    required this.economyMode,
    required this.craftingEnabled,
    required this.survivalEnabled,
    required this.deathModel,
    required this.factionsEnabled,
    required this.moralityMode,
    required this.stealthEnabled,
    required this.travelMode,
    required this.socialSim,
    required this.globalSim,
  });

  factory Features.defaults() => const Features(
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
}


