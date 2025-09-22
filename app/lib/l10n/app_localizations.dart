import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'InfiniteWorldsSaga'**
  String get appTitle;

  /// No description provided for @homeCreateWorld.
  ///
  /// In en, this message translates to:
  /// **'Create World'**
  String get homeCreateWorld;

  /// No description provided for @homeSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get homeSettings;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsApiKeys.
  ///
  /// In en, this message translates to:
  /// **'API Keys'**
  String get settingsApiKeys;

  /// No description provided for @settingsOpenAI.
  ///
  /// In en, this message translates to:
  /// **'OpenAI API Key'**
  String get settingsOpenAI;

  /// No description provided for @settingsOpenRouter.
  ///
  /// In en, this message translates to:
  /// **'OpenRouter API Key'**
  String get settingsOpenRouter;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @commonSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get commonSaved;

  /// No description provided for @worldTitle.
  ///
  /// In en, this message translates to:
  /// **'Create World'**
  String get worldTitle;

  /// No description provided for @worldPresetBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get worldPresetBook;

  /// No description provided for @worldPresetAdventure.
  ///
  /// In en, this message translates to:
  /// **'Adventure'**
  String get worldPresetAdventure;

  /// No description provided for @worldPresetSurvival.
  ///
  /// In en, this message translates to:
  /// **'Survival'**
  String get worldPresetSurvival;

  /// No description provided for @worldPresetHardSim.
  ///
  /// In en, this message translates to:
  /// **'Hard-sim'**
  String get worldPresetHardSim;

  /// No description provided for @worldGenre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get worldGenre;

  /// No description provided for @worldStyle.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get worldStyle;

  /// No description provided for @worldMagic.
  ///
  /// In en, this message translates to:
  /// **'Magic/Tech'**
  String get worldMagic;

  /// No description provided for @worldCombat.
  ///
  /// In en, this message translates to:
  /// **'Combat'**
  String get worldCombat;

  /// No description provided for @worldCombatMode.
  ///
  /// In en, this message translates to:
  /// **'Combat mode'**
  String get worldCombatMode;

  /// No description provided for @worldInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get worldInventory;

  /// No description provided for @worldAttributes.
  ///
  /// In en, this message translates to:
  /// **'Attributes/Skills'**
  String get worldAttributes;

  /// No description provided for @worldDice.
  ///
  /// In en, this message translates to:
  /// **'Dice'**
  String get worldDice;

  /// No description provided for @worldEconomy.
  ///
  /// In en, this message translates to:
  /// **'Economy'**
  String get worldEconomy;

  /// No description provided for @worldCrafting.
  ///
  /// In en, this message translates to:
  /// **'Crafting/Repair'**
  String get worldCrafting;

  /// No description provided for @worldSurvival.
  ///
  /// In en, this message translates to:
  /// **'Survival (sleep/food/water)'**
  String get worldSurvival;

  /// No description provided for @worldDeath.
  ///
  /// In en, this message translates to:
  /// **'Death'**
  String get worldDeath;

  /// No description provided for @worldFactions.
  ///
  /// In en, this message translates to:
  /// **'Factions/Reputation'**
  String get worldFactions;

  /// No description provided for @worldMorality.
  ///
  /// In en, this message translates to:
  /// **'Morality/Law'**
  String get worldMorality;

  /// No description provided for @worldStealth.
  ///
  /// In en, this message translates to:
  /// **'Stealth'**
  String get worldStealth;

  /// No description provided for @worldTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel/Map'**
  String get worldTravel;

  /// No description provided for @worldSocialSim.
  ///
  /// In en, this message translates to:
  /// **'Social simulation'**
  String get worldSocialSim;

  /// No description provided for @worldGlobalSim.
  ///
  /// In en, this message translates to:
  /// **'Global events'**
  String get worldGlobalSim;

  /// No description provided for @worldCreate.
  ///
  /// In en, this message translates to:
  /// **'Create world'**
  String get worldCreate;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ru': return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
