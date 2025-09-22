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
}


