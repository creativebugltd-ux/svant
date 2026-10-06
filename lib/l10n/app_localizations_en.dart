// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LEn extends L {
  LEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'svānt';

  @override
  String get tagline => 'The light you tend within.';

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
  String get aboutTooltip => 'About svānt';

  @override
  String get catAll => 'All';

  @override
  String get catAarti => 'Aarti';

  @override
  String get catStotra => 'Stotra';

  @override
  String get catMantra => 'Mantra';

  @override
  String get catChalisa => 'Chalisa';

  @override
  String get catOther => 'Other';

  @override
  String get shareTooltip => 'Share svānt';

  @override
  String get shareMessage =>
      'svānt — aartis, stotras and mantras of the tradition, gathered in one calm place. The light you tend within.\nhttps://play.google.com/store/apps/details?id=com.svant.app';

  @override
  String get favouritesEmpty => 'Tap the heart on any aarti to keep it here.';

  @override
  String get addFavourite => 'Add to favourites';

  @override
  String get removeFavourite => 'Remove from favourites';

  @override
  String get notFound => 'Not found';

  @override
  String get aboutTitle => 'About svānt';

  @override
  String get language => 'Language';

  @override
  String get langEnglish => 'English';

  @override
  String get langMarathi => 'मराठी';

  @override
  String get secName => 'The name';

  @override
  String get nameHead => 'स्वान्त';

  @override
  String get name1 =>
      'svānt joins sva (स्व) — “one’s own” — and anta (अन्त) — “the innermost”: the most sacred part of our inner self. It is a word that speaks straight to the core within, to the most peaceful part of who we are.';

  @override
  String get name2 =>
      'There is a beautiful mention of it at the opening of Tulsidas’s Rāmcaritmānas: he says he tells the divine story of Lord Rama for svāntaḥ sukhāya (स्वान्तः सुखाय) — for the joy of his own inner self.';

  @override
  String get nameTurn1 => 'This is the heart of svānt.';

  @override
  String get nameTurn2 =>
      'The joy of the inner self is not always found by seeking outside. Sometimes it comes by turning within.';

  @override
  String get secWhy => 'Why it exists';

  @override
  String get why1 =>
      'Some things we do not learn.\nThey are already rooted somewhere within us —\ncarried in the traditions and values we keep.';

  @override
  String get why2 =>
      'The aarti heard at home every morning.\nA śloka learnt by heart as a child.\nA tale from the Puranas, told by your grandmother in the shrine room.\nA mantra or a chant that returns on its own when a festival comes around.';

  @override
  String get why3 =>
      'Time moves on. Life grows hurried.\nAnd slowly these things drift away.';

  @override
  String get why4 =>
      'They do not disappear —\nit just becomes a little harder, in everyday life, to reach them.';

  @override
  String get why5 =>
      'svānt is an attempt to bring yourself back to those traditions and values. To keep the aartis, stotras and mantras of the tradition — with their meaning, their context and the stories behind them — simply within reach. That is the whole intent.';

  @override
  String get secComing => 'What’s coming';

  @override
  String get coming1 =>
      'svānt is still new, and growing slowly. New texts, deeper meaning and commentary, rites and observances, recitations you can simply listen to, and much more — all of it is on the way.';

  @override
  String get coming2 =>
      'If something is missing, unclear, or wrong — please tell us. We read every message you send.';

  @override
  String contactCopied(String email) {
    return 'No mail app opened — address copied: $email';
  }

  @override
  String get feedbackHint => 'Your message…';

  @override
  String get sendButton => 'Send';

  @override
  String get feedbackThanks => 'Opening your mail app…';

  @override
  String get closingLine => 'The light you tend within.';

  @override
  String get appVersion => 'svānt · v1.0.0';
}
