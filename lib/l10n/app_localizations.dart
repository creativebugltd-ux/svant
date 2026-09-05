import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_mr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L
/// returned by `L.of(context)`.
///
/// Applications need to include `L.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L.localizationsDelegates,
///   supportedLocales: L.supportedLocales,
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
/// be consistent with the languages listed in the L.supportedLocales
/// property.
abstract class L {
  L(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L of(BuildContext context) {
    return Localizations.of<L>(context, L)!;
  }

  static const LocalizationsDelegate<L> delegate = _LDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('mr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Svānt'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'a daily journey back to your own inner light, with Svānt'**
  String get tagline;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get navLibrary;

  /// No description provided for @navFavourites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get navFavourites;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search aartis, deities…'**
  String get searchHint;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get noMatches;

  /// No description provided for @libraryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the library.'**
  String get libraryLoadError;

  /// No description provided for @aboutTooltip.
  ///
  /// In en, this message translates to:
  /// **'About Svānt'**
  String get aboutTooltip;

  /// No description provided for @favouritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any aarti to keep it here.'**
  String get favouritesEmpty;

  /// No description provided for @addFavourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get addFavourite;

  /// No description provided for @removeFavourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get removeFavourite;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get notFound;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About Svānt'**
  String get aboutTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @langEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @langMarathi.
  ///
  /// In en, this message translates to:
  /// **'मराठी'**
  String get langMarathi;

  /// No description provided for @nameGloss.
  ///
  /// In en, this message translates to:
  /// **'one\'s own inner heart'**
  String get nameGloss;

  /// No description provided for @secName.
  ///
  /// In en, this message translates to:
  /// **'The name'**
  String get secName;

  /// No description provided for @secWhy.
  ///
  /// In en, this message translates to:
  /// **'Why we made it'**
  String get secWhy;

  /// No description provided for @secWrite.
  ///
  /// In en, this message translates to:
  /// **'Write to us'**
  String get secWrite;

  /// No description provided for @secGrow.
  ///
  /// In en, this message translates to:
  /// **'Help it grow'**
  String get secGrow;

  /// No description provided for @name1.
  ///
  /// In en, this message translates to:
  /// **'svānta — from sva, \'one\'s own\', and anta, \'the innermost\'.'**
  String get name1;

  /// No description provided for @name2.
  ///
  /// In en, this message translates to:
  /// **'The part of you that is only yours.'**
  String get name2;

  /// No description provided for @name3.
  ///
  /// In en, this message translates to:
  /// **'Tulsidas opens the Rāmcaritmānas by saying he tells the whole story svāntaḥ sukhāya — for the joy of his own heart. Not to teach. Not to be heard. For the quiet pleasure of holding it close.'**
  String get name3;

  /// No description provided for @name4.
  ///
  /// In en, this message translates to:
  /// **'That is the whole idea.'**
  String get name4;

  /// No description provided for @nameTurn1.
  ///
  /// In en, this message translates to:
  /// **'Practice doesn\'t always begin by reaching outward.'**
  String get nameTurn1;

  /// No description provided for @nameTurn2.
  ///
  /// In en, this message translates to:
  /// **'Sometimes it begins by turning in.'**
  String get nameTurn2;

  /// No description provided for @why1.
  ///
  /// In en, this message translates to:
  /// **'Every evening, a flame is lifted and circled before the divine — the aarti, an offering of light. The gesture says something simple: the light you carry outward is the light you keep within.'**
  String get why1;

  /// No description provided for @why2.
  ///
  /// In en, this message translates to:
  /// **'Somewhere along the way, the words got harder to reach. Scattered across books, half-remembered, buried under pop-ups and paywalls and things asking for your attention.'**
  String get why2;

  /// No description provided for @why3.
  ///
  /// In en, this message translates to:
  /// **'Svānt is a place to put them back within reach.'**
  String get why3;

  /// No description provided for @why4.
  ///
  /// In en, this message translates to:
  /// **'The aartis, stotras and mantras of the tradition — with their meanings, their sound, the stories behind them — set to the turning of the festival year.'**
  String get why4;

  /// No description provided for @whyNoNoise.
  ///
  /// In en, this message translates to:
  /// **'No noise.'**
  String get whyNoNoise;

  /// No description provided for @whyNothingBetween.
  ///
  /// In en, this message translates to:
  /// **'Nothing between you and the prayer.'**
  String get whyNothingBetween;

  /// No description provided for @why6.
  ///
  /// In en, this message translates to:
  /// **'Just the words, and the practice of returning to them.'**
  String get why6;

  /// No description provided for @writeIntro.
  ///
  /// In en, this message translates to:
  /// **'A line that\'s wrong. A question. An idea. Something you think we should know.'**
  String get writeIntro;

  /// No description provided for @contactFallback.
  ///
  /// In en, this message translates to:
  /// **'Write to us at {email}'**
  String contactFallback(String email);

  /// No description provided for @growQuestion.
  ///
  /// In en, this message translates to:
  /// **'What\'s missing?'**
  String get growQuestion;

  /// No description provided for @grow1.
  ///
  /// In en, this message translates to:
  /// **'A text you keep looking for.'**
  String get grow1;

  /// No description provided for @grow2.
  ///
  /// In en, this message translates to:
  /// **'A word that isn\'t clear.'**
  String get grow2;

  /// No description provided for @grow3.
  ///
  /// In en, this message translates to:
  /// **'Something that would make the practice easier to keep.'**
  String get grow3;

  /// No description provided for @growClose.
  ///
  /// In en, this message translates to:
  /// **'Tell us — we read everything.'**
  String get growClose;

  /// No description provided for @feedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Your message…'**
  String get feedbackHint;

  /// No description provided for @sendButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendButton;

  /// No description provided for @feedbackThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you — we read everything.'**
  String get feedbackThanks;

  /// No description provided for @closingLine.
  ///
  /// In en, this message translates to:
  /// **'Svānt — the light you tend.'**
  String get closingLine;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Svānt · v1.0.0'**
  String get appVersion;
}

class _LDelegate extends LocalizationsDelegate<L> {
  const _LDelegate();

  @override
  Future<L> load(Locale locale) {
    return SynchronousFuture<L>(lookupL(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_LDelegate old) => false;
}

L lookupL(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return LEn();
    case 'mr':
      return LMr();
  }

  throw FlutterError(
    'L.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
