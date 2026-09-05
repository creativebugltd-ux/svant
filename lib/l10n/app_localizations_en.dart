// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LEn extends L {
  LEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Svānt';

  @override
  String get tagline =>
      'a daily journey back to your own inner light, with Svānt';

  @override
  String get navLibrary => 'Library';

  @override
  String get navFavourites => 'Favourites';

  @override
  String get searchHint => 'Search aartis, deities…';

  @override
  String get noMatches => 'No matches';

  @override
  String get libraryLoadError => 'Could not load the library.';

  @override
  String get aboutTooltip => 'About Svānt';

  @override
  String get favouritesEmpty => 'Tap the heart on any aarti to keep it here.';

  @override
  String get addFavourite => 'Add to favourites';

  @override
  String get removeFavourite => 'Remove from favourites';

  @override
  String get notFound => 'Not found';

  @override
  String get aboutTitle => 'About Svānt';

  @override
  String get language => 'Language';

  @override
  String get langEnglish => 'English';

  @override
  String get langMarathi => 'मराठी';

  @override
  String get nameGloss => 'one\'s own inner heart';

  @override
  String get secName => 'The name';

  @override
  String get secWhy => 'Why we made it';

  @override
  String get secWrite => 'Write to us';

  @override
  String get secGrow => 'Help it grow';

  @override
  String get name1 =>
      'svānta — from sva, \'one\'s own\', and anta, \'the innermost\'.';

  @override
  String get name2 => 'The part of you that is only yours.';

  @override
  String get name3 =>
      'Tulsidas opens the Rāmcaritmānas by saying he tells the whole story svāntaḥ sukhāya — for the joy of his own heart. Not to teach. Not to be heard. For the quiet pleasure of holding it close.';

  @override
  String get name4 => 'That is the whole idea.';

  @override
  String get nameTurn1 => 'Practice doesn\'t always begin by reaching outward.';

  @override
  String get nameTurn2 => 'Sometimes it begins by turning in.';

  @override
  String get why1 =>
      'Every evening, a flame is lifted and circled before the divine — the aarti, an offering of light. The gesture says something simple: the light you carry outward is the light you keep within.';

  @override
  String get why2 =>
      'Somewhere along the way, the words got harder to reach. Scattered across books, half-remembered, buried under pop-ups and paywalls and things asking for your attention.';

  @override
  String get why3 => 'Svānt is a place to put them back within reach.';

  @override
  String get why4 =>
      'The aartis, stotras and mantras of the tradition — with their meanings, their sound, the stories behind them — set to the turning of the festival year.';

  @override
  String get whyNoNoise => 'No noise.';

  @override
  String get whyNothingBetween => 'Nothing between you and the prayer.';

  @override
  String get why6 => 'Just the words, and the practice of returning to them.';

  @override
  String get writeIntro =>
      'A line that\'s wrong. A question. An idea. Something you think we should know.';

  @override
  String contactFallback(String email) {
    return 'Write to us at $email';
  }

  @override
  String get growQuestion => 'What\'s missing?';

  @override
  String get grow1 => 'A text you keep looking for.';

  @override
  String get grow2 => 'A word that isn\'t clear.';

  @override
  String get grow3 => 'Something that would make the practice easier to keep.';

  @override
  String get growClose => 'Tell us — we read everything.';

  @override
  String get feedbackHint => 'Your message…';

  @override
  String get sendButton => 'Send';

  @override
  String get feedbackThanks => 'Thank you — we read everything.';

  @override
  String get closingLine => 'Svānt — the light you tend.';

  @override
  String get appVersion => 'Svānt · v1.0.0';
}
