/// Panchang model — a light, bundled approximation.
///
/// Backed by `assets/data/panchang.json`: amanta lunar-month boundaries and a
/// list of observances (utsav / jayanti / ekadashi / vrat), each with an
/// optional moonrise time. Month + paksha are derived by a 15-day split from
/// the month's start and are approximate; a computed panchāng engine can
/// replace [PanchangData.resolve] later without touching the UI.
///
/// The stripe always renders in Marathi — panchang is Marathi-almanac content,
/// independent of the app's UI language.
library;

DateTime _day(String iso) {
  final d = DateTime.parse(iso);
  return DateTime(d.year, d.month, d.day);
}

class PanchangMonth {
  const PanchangMonth({required this.start, required this.mr});

  final DateTime start;
  final String mr;

  factory PanchangMonth.fromJson(Map<String, dynamic> j) => PanchangMonth(
        start: _day(j['start'] as String),
        mr: (j['mr'] ?? j['name']) as String,
      );
}

/// What kind of day it is, most prominent first.
enum ObservanceKind { utsav, jayanti, ekadashi, vrat }

ObservanceKind _kind(String? raw) {
  switch (raw) {
    case 'utsav':
    case 'festival':
      return ObservanceKind.utsav;
    case 'jayanti':
      return ObservanceKind.jayanti;
    case 'ekadashi':
      return ObservanceKind.ekadashi;
    default:
      return ObservanceKind.vrat;
  }
}

class PanchangObservance {
  const PanchangObservance({
    required this.date,
    required this.mr,
    required this.kind,
    this.moonrise,
  });

  final DateTime date;
  final String mr;
  final ObservanceKind kind;

  /// Local moonrise, "HH:mm" (24h), for the almanac's reference city. Shown on
  /// days where it matters (Sankashti Chaturthi). Null when not supplied.
  final String? moonrise;

  factory PanchangObservance.fromJson(Map<String, dynamic> j) =>
      PanchangObservance(
        date: _day(j['date'] as String),
        mr: (j['mr'] ?? j['name'] ?? j['en']) as String,
        kind: _kind(j['kind'] as String?),
        moonrise: (j['moonrise'] as String?)?.trim().isEmpty ?? true
            ? null
            : (j['moonrise'] as String).trim(),
      );
}

class PanchangData {
  const PanchangData({
    required this.months,
    required this.observances,
    this.moonriseCity,
  });

  final List<PanchangMonth> months;
  final List<PanchangObservance> observances;

  /// The city the seeded moonrise times refer to (e.g. "मुंबई").
  final String? moonriseCity;

  factory PanchangData.fromJson(Map<String, dynamic> j) {
    final months = (((j['months'] as List?) ?? const []))
        .map((e) => PanchangMonth.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    final raw = (j['observances'] ?? j['festivals']) as List? ?? const [];
    final observances = raw
        .map((e) => PanchangObservance.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    return PanchangData(
      months: months,
      observances: observances,
      moonriseCity: j['_moonriseCity'] as String?,
    );
  }

  /// Resolve the panchang facts for [today] (a date, no time component).
  PanchangToday resolve(DateTime today) {
    final onDay =
        observances.where((o) => o.date == today).toList()
          ..sort((a, b) => a.kind.index.compareTo(b.kind.index));

    final highlight = onDay.isEmpty ? null : onDay.first;
    String? moonrise;
    for (final o in onDay) {
      if (o.moonrise != null) {
        moonrise = o.moonrise;
        break;
      }
    }

    PanchangMonth? month;
    for (final m in months) {
      if (!m.start.isAfter(today)) {
        month = m;
      } else {
        break;
      }
    }
    final isShukla =
        month == null ? true : today.difference(month.start).inDays < 15;

    return PanchangToday(
      date: today,
      highlight: highlight,
      moonrise: moonrise,
      month: month,
      isShuklaPaksha: isShukla,
    );
  }
}

class PanchangToday {
  const PanchangToday({
    required this.date,
    required this.highlight,
    required this.moonrise,
    required this.month,
    required this.isShuklaPaksha,
  });

  final DateTime date;
  final PanchangObservance? highlight;
  final String? moonrise;
  final PanchangMonth? month;
  final bool isShuklaPaksha;
}
