import 'package:flutter/foundation.dart';
import 'features.dart';

@immutable
class GameConfig {
  final String genre;
  final String style;
  final String magicOrTechLevel; // none|low|mid|high
  final String language; // ru-RU, en-US
  final Features features;

  const GameConfig({
    required this.genre,
    required this.style,
    required this.magicOrTechLevel,
    required this.language,
    required this.features,
  });

  factory GameConfig.defaults() => GameConfig(
        genre: 'fantasy',
        style: 'heroic',
        magicOrTechLevel: 'mid',
        language: 'ru-RU',
        features: Features.defaults(),
      );

  Map<String, Object> toMap() => {
        'genre': genre,
        'style': style,
        'magicOrTechLevel': magicOrTechLevel,
        'language': language,
        'features': features.toMap(),
      };

  factory GameConfig.fromMap(Map<String, Object?> map) => GameConfig(
        genre: (map['genre'] as String?) ?? 'fantasy',
        style: (map['style'] as String?) ?? 'heroic',
        magicOrTechLevel: (map['magicOrTechLevel'] as String?) ?? 'mid',
        language: (map['language'] as String?) ?? 'ru-RU',
        features: Features.fromMap(
            (map['features'] as Map?)?.cast<String, Object?>() ??
                <String, Object?>{}),
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GameConfig &&
        other.genre == genre &&
        other.style == style &&
        other.magicOrTechLevel == magicOrTechLevel &&
        other.language == language &&
        other.features == features;
  }

  @override
  int get hashCode =>
      Object.hash(genre, style, magicOrTechLevel, language, features);
}
