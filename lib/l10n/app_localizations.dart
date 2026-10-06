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
  /// **'svānt'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'The light you tend within.'**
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
  /// **'About svānt'**
  String get aboutTooltip;

  /// No description provided for @catAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get catAll;

  /// No description provided for @catAarti.
  ///
  /// In en, this message translates to:
  /// **'Aarti'**
  String get catAarti;

  /// No description provided for @catStotra.
  ///
  /// In en, this message translates to:
  /// **'Stotra'**
  String get catStotra;

  /// No description provided for @catMantra.
  ///
  /// In en, this message translates to:
  /// **'Mantra'**
  String get catMantra;

  /// No description provided for @catChalisa.
  ///
  /// In en, this message translates to:
  /// **'Chalisa'**
  String get catChalisa;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// No description provided for @shareTooltip.
  ///
  /// In en, this message translates to:
  /// **'Share svānt'**
  String get shareTooltip;

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'svānt — aartis, stotras and mantras of the tradition, gathered in one calm place. The light you tend within.\nhttps://play.google.com/store/apps/details?id=com.svant.app'**
  String get shareMessage;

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
  /// **'About svānt'**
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

  /// No description provided for @secName.
  ///
  /// In en, this message translates to:
  /// **'The name'**
  String get secName;

  /// No description provided for @nameHead.
  ///
  /// In en, this message translates to:
  /// **'स्वान्त'**
  String get nameHead;

  /// No description provided for @name1.
  ///
  /// In en, this message translates to:
  /// **'svānt joins sva (स्व) — “one’s own” — and anta (अन्त) — “the innermost”: the most sacred part of our inner self. It is a word that speaks straight to the core within, to the most peaceful part of who we are.'**
  String get name1;

  /// No description provided for @name2.
  ///
  /// In en, this message translates to:
  /// **'There is a beautiful mention of it at the opening of Tulsidas’s Rāmcaritmānas: he says he tells the divine story of Lord Rama for svāntaḥ sukhāya (स्वान्तः सुखाय) — for the joy of his own inner self.'**
  String get name2;

  /// No description provided for @nameTurn1.
  ///
  /// In en, this message translates to:
  /// **'This is the heart of svānt.'**
  String get nameTurn1;

  /// No description provided for @nameTurn2.
  ///
  /// In en, this message translates to:
  /// **'The joy of the inner self is not always found by seeking outside. Sometimes it comes by turning within.'**
  String get nameTurn2;

  /// No description provided for @secWhy.
  ///
  /// In en, this message translates to:
  /// **'Why it exists'**
  String get secWhy;

  /// No description provided for @why1.
  ///
  /// In en, this message translates to:
  /// **'Some things we do not learn.\nThey are already rooted somewhere within us —\ncarried in the traditions and values we keep.'**
  String get why1;

  /// No description provided for @why2.
  ///
  /// In en, this message translates to:
  /// **'The aarti heard at home every morning.\nA śloka learnt by heart as a child.\nA tale from the Puranas, told by your grandmother in the shrine room.\nA mantra or a chant that returns on its own when a festival comes around.'**
  String get why2;

  /// No description provided for @why3.
  ///
  /// In en, this message translates to:
  /// **'Time moves on. Life grows hurried.\nAnd slowly these things drift away.'**
  String get why3;

  /// No description provided for @why4.
  ///
  /// In en, this message translates to:
  /// **'They do not disappear —\nit just becomes a little harder, in everyday life, to reach them.'**
  String get why4;

  /// No description provided for @why5.
  ///
  /// In en, this message translates to:
  /// **'svānt is an attempt to bring yourself back to those traditions and values. To keep the aartis, stotras and mantras of the tradition — with their meaning, their context and the stories behind them — simply within reach. That is the whole intent.'**
  String get why5;

  /// No description provided for @secComing.
  ///
  /// In en, this message translates to:
  /// **'What’s coming'**
  String get secComing;

  /// No description provided for @coming1.
  ///
  /// In en, this message translates to:
  /// **'svānt is still new, and growing slowly. New texts, deeper meaning and commentary, rites and observances, recitations you can simply listen to, and much more — all of it is on the way.'**
  String get coming1;

  /// No description provided for @coming2.
  ///
  /// In en, this message translates to:
  /// **'If something is missing, unclear, or wrong — please tell us. We read every message you send.'**
  String get coming2;

  /// No description provided for @contactCopied.
  ///
  /// In en, this message translates to:
  /// **'No mail app opened — address copied: {email}'**
  String contactCopied(String email);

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
  /// **'Opening your mail app…'**
  String get feedbackThanks;

  /// No description provided for @closingLine.
  ///
  /// In en, this message translates to:
  /// **'The light you tend within.'**
  String get closingLine;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'svānt · v1.0.0'**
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
