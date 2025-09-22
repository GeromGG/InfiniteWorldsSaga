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

  Features copyWith({
    bool? combatEnabled,
    String? combatMode,
    String? inventoryMode,
    bool? attributesEnabled,
    String? diceVisibility,
    String? economyMode,
    bool? craftingEnabled,
    bool? survivalEnabled,
    String? deathModel,
    bool? factionsEnabled,
    String? moralityMode,
    bool? stealthEnabled,
    String? travelMode,
    String? socialSim,
    String? globalSim,
  }) {
    return Features(
      combatEnabled: combatEnabled ?? this.combatEnabled,
      combatMode: combatMode ?? this.combatMode,
      inventoryMode: inventoryMode ?? this.inventoryMode,
      attributesEnabled: attributesEnabled ?? this.attributesEnabled,
      diceVisibility: diceVisibility ?? this.diceVisibility,
      economyMode: economyMode ?? this.economyMode,
      craftingEnabled: craftingEnabled ?? this.craftingEnabled,
      survivalEnabled: survivalEnabled ?? this.survivalEnabled,
      deathModel: deathModel ?? this.deathModel,
      factionsEnabled: factionsEnabled ?? this.factionsEnabled,
      moralityMode: moralityMode ?? this.moralityMode,
      stealthEnabled: stealthEnabled ?? this.stealthEnabled,
      travelMode: travelMode ?? this.travelMode,
      socialSim: socialSim ?? this.socialSim,
      globalSim: globalSim ?? this.globalSim,
    );
  }

  Map<String, Object> toMap() => {
        'combatEnabled': combatEnabled,
        'combatMode': combatMode,
        'inventoryMode': inventoryMode,
        'attributesEnabled': attributesEnabled,
        'diceVisibility': diceVisibility,
        'economyMode': economyMode,
        'craftingEnabled': craftingEnabled,
        'survivalEnabled': survivalEnabled,
        'deathModel': deathModel,
        'factionsEnabled': factionsEnabled,
        'moralityMode': moralityMode,
        'stealthEnabled': stealthEnabled,
        'travelMode': travelMode,
        'socialSim': socialSim,
        'globalSim': globalSim,
      };

  factory Features.fromMap(Map<String, Object?> map) {
    return Features(
      combatEnabled: (map['combatEnabled'] as bool?) ?? true,
      combatMode: (map['combatMode'] as String?) ?? 'turn_based',
      inventoryMode: (map['inventoryMode'] as String?) ?? 'light',
      attributesEnabled: (map['attributesEnabled'] as bool?) ?? true,
      diceVisibility: (map['diceVisibility'] as String?) ?? 'hidden',
      economyMode: (map['economyMode'] as String?) ?? 'stable',
      craftingEnabled: (map['craftingEnabled'] as bool?) ?? false,
      survivalEnabled: (map['survivalEnabled'] as bool?) ?? false,
      deathModel: (map['deathModel'] as String?) ?? 'injuries',
      factionsEnabled: (map['factionsEnabled'] as bool?) ?? true,
      moralityMode: (map['moralityMode'] as String?) ?? 'off',
      stealthEnabled: (map['stealthEnabled'] as bool?) ?? true,
      travelMode: (map['travelMode'] as String?) ?? 'abstract',
      socialSim: (map['socialSim'] as String?) ?? 'summary',
      globalSim: (map['globalSim'] as String?) ?? 'rare',
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Features &&
        other.combatEnabled == combatEnabled &&
        other.combatMode == combatMode &&
        other.inventoryMode == inventoryMode &&
        other.attributesEnabled == attributesEnabled &&
        other.diceVisibility == diceVisibility &&
        other.economyMode == economyMode &&
        other.craftingEnabled == craftingEnabled &&
        other.survivalEnabled == survivalEnabled &&
        other.deathModel == deathModel &&
        other.factionsEnabled == factionsEnabled &&
        other.moralityMode == moralityMode &&
        other.stealthEnabled == stealthEnabled &&
        other.travelMode == travelMode &&
        other.socialSim == socialSim &&
        other.globalSim == globalSim;
  }

  @override
  int get hashCode => Object.hash(
        combatEnabled,
        combatMode,
        inventoryMode,
        attributesEnabled,
        diceVisibility,
        economyMode,
        craftingEnabled,
        survivalEnabled,
        deathModel,
        factionsEnabled,
        moralityMode,
        stealthEnabled,
        travelMode,
        socialSim,
        globalSim,
      );
}
