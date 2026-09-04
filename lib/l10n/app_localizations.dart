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
  /// **'a daily return to your own inner light'**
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

  /// No description provided for @secMeaning.
  ///
  /// In en, this message translates to:
  /// **'The meaning'**
  String get secMeaning;

  /// No description provided for @secInspiration.
  ///
  /// In en, this message translates to:
  /// **'The inspiration'**
  String get secInspiration;

  /// No description provided for @secValues.
  ///
  /// In en, this message translates to:
  /// **'What Svānt stands for'**
  String get secValues;

  /// No description provided for @secContact.
  ///
  /// In en, this message translates to:
  /// **'Get in touch'**
  String get secContact;

  /// No description provided for @secFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help make Svānt better'**
  String get secFeedback;

  /// No description provided for @meaning1.
  ///
  /// In en, this message translates to:
  /// **'Svānt speaks to the inner heart — the inmost self, the place within.'**
  String get meaning1;

  /// No description provided for @meaning2.
  ///
  /// In en, this message translates to:
  /// **'There is a beautiful echo of the word in the opening of Tulsidas\'s Rāmcaritmānas, where he describes telling the story svāntaḥ sukhāya — for the joy of his own heart.'**
  String get meaning2;

  /// No description provided for @meaning3.
  ///
  /// In en, this message translates to:
  /// **'That idea sits at the heart of Svānt: practice does not always begin with seeking something outside ourselves. Sometimes it begins by returning within.'**
  String get meaning3;

  /// No description provided for @meaning4.
  ///
  /// In en, this message translates to:
  /// **'The ā is deliberately retained in the name, and in our identity it is always set in gold.'**
  String get meaning4;

  /// No description provided for @inspiration1.
  ///
  /// In en, this message translates to:
  /// **'Aarti is an offering of light.'**
  String get inspiration1;

  /// No description provided for @inspiration2.
  ///
  /// In en, this message translates to:
  /// **'Every evening, a small flame is lifted before the divine. But the gesture points to something deeper too: the light we offer outward is also a light we tend within.'**
  String get inspiration2;

  /// No description provided for @inspiration3.
  ///
  /// In en, this message translates to:
  /// **'Svānt is a place to return to that practice.'**
  String get inspiration3;

  /// No description provided for @inspiration4.
  ///
  /// In en, this message translates to:
  /// **'It brings together the aartis, stotras and mantras of the Sanātana tradition, with their meanings, pronunciations and stories, alongside the rhythm of the festival year.'**
  String get inspiration4;

  /// No description provided for @inspirationNoNoise.
  ///
  /// In en, this message translates to:
  /// **'No noise.'**
  String get inspirationNoNoise;

  /// No description provided for @inspirationNoAds.
  ///
  /// In en, this message translates to:
  /// **'No advertising between you and the prayer.'**
  String get inspirationNoAds;

  /// No description provided for @inspiration6.
  ///
  /// In en, this message translates to:
  /// **'Just the words, the meaning and the practice — made easier to return to, every day.'**
  String get inspiration6;

  /// No description provided for @inspirationClose.
  ///
  /// In en, this message translates to:
  /// **'Svānt is the inner light you tend.'**
  String get inspirationClose;

  /// No description provided for @valRooted.
  ///
  /// In en, this message translates to:
  /// **'Rooted'**
  String get valRooted;

  /// No description provided for @valRootedDesc.
  ///
  /// In en, this message translates to:
  /// **'In tradition, not trapped by nostalgia.'**
  String get valRootedDesc;

  /// No description provided for @valAuthentic.
  ///
  /// In en, this message translates to:
  /// **'Authentic'**
  String get valAuthentic;

  /// No description provided for @valAuthenticDesc.
  ///
  /// In en, this message translates to:
  /// **'Plain-spoken. No claims, no pretense.'**
  String get valAuthenticDesc;

  /// No description provided for @valCrafted.
  ///
  /// In en, this message translates to:
  /// **'Crafted'**
  String get valCrafted;

  /// No description provided for @valCraftedDesc.
  ///
  /// In en, this message translates to:
  /// **'Material, detail and meaning.'**
  String get valCraftedDesc;

  /// No description provided for @valCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get valCalm;

  /// No description provided for @valCalmDesc.
  ///
  /// In en, this message translates to:
  /// **'Quiet confidence. Deep, not loud.'**
  String get valCalmDesc;

  /// No description provided for @valForAll.
  ///
  /// In en, this message translates to:
  /// **'For all'**
  String get valForAll;

  /// No description provided for @valForAllDesc.
  ///
  /// In en, this message translates to:
  /// **'For today\'s seeker. For the world.'**
  String get valForAllDesc;

  /// No description provided for @contact1.
  ///
  /// In en, this message translates to:
  /// **'A correction to a text.'**
  String get contact1;

  /// No description provided for @contact2.
  ///
  /// In en, this message translates to:
  /// **'A question.'**
  String get contact2;

  /// No description provided for @contact3.
  ///
  /// In en, this message translates to:
  /// **'A partnership idea.'**
  String get contact3;

  /// No description provided for @contact4.
  ///
  /// In en, this message translates to:
  /// **'Or simply something you think we should know.'**
  String get contact4;

  /// No description provided for @contactFallback.
  ///
  /// In en, this message translates to:
  /// **'Write to us at {email}'**
  String contactFallback(String email);

  /// No description provided for @feedbackQuestion.
  ///
  /// In en, this message translates to:
  /// **'What would you like to see here?'**
  String get feedbackQuestion;

  /// No description provided for @feedback1.
  ///
  /// In en, this message translates to:
  /// **'A text you want us to add?'**
  String get feedback1;

  /// No description provided for @feedback2.
  ///
  /// In en, this message translates to:
  /// **'Something that isn\'t clear?'**
  String get feedback2;

  /// No description provided for @feedback3.
  ///
  /// In en, this message translates to:
  /// **'A feature that would make your practice easier?'**
  String get feedback3;

  /// No description provided for @feedbackClose.
  ///
  /// In en, this message translates to:
  /// **'Tell us. We read everything.'**
  String get feedbackClose;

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
