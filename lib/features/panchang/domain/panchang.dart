/// Panchang model — a light, bundled approximation.
///
/// Backed by `assets/data/panchang.json`: amanta lunar-month boundaries and a
/// curated festival list. Month + paksha are derived by a 15-day split from the
/// month's start and are approximate; a computed panchāng engine can replace
/// [PanchangData.resolve] later without touching the UI.
library;

DateTime _day(String iso) {
  final d = DateTime.parse(iso);
  return DateTime(d.year, d.month, d.day);
}

class PanchangMonth {
  const PanchangMonth({required this.start, required this.en, required this.mr});

  final DateTime start;
  final String en;
  final String mr;

  factory PanchangMonth.fromJson(Map<String, dynamic> j) => PanchangMonth(
        start: _day(j['start'] as String),
        en: j['en'] as String,
        mr: j['mr'] as String,
      );

  String name(String lang) => lang == 'mr' ? mr : en;
}

class PanchangFestival {
  const PanchangFestival({
    required this.date,
    required this.en,
    required this.mr,
  });

  final DateTime date;
  final String en;
  final String mr;

  factory PanchangFestival.fromJson(Map<String, dynamic> j) => PanchangFestival(
        date: _day(j['date'] as String),
        en: j['en'] as String,
        mr: j['mr'] as String,
      );

  String name(String lang) => lang == 'mr' ? mr : en;
}

class PanchangData {
  const PanchangData({required this.months, required this.festivals});

  final List<PanchangMonth> months;
  final List<PanchangFestival> festivals;

  factory PanchangData.fromJson(Map<String, dynamic> j) {
    final months = ((j['months'] as List?) ?? const [])
        .map((e) => PanchangMonth.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    final festivals = ((j['festivals'] as List?) ?? const [])
        .map((e) => PanchangFestival.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    return PanchangData(months: months, festivals: festivals);
  }

  /// Resolve the panchang facts for [today] (a date, no time component).
  PanchangToday resolve(DateTime today) {
    PanchangFestival? festival;
    for (final f in festivals) {
      if (f.date == today) {
        festival = f;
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
      festival: festival,
      month: month,
      isShuklaPaksha: isShukla,
    );
  }
}

class PanchangToday {
  const PanchangToday({
    required this.date,
    required this.festival,
    required this.month,
    required this.isShuklaPaksha,
  });

  final DateTime date;
  final PanchangFestival? festival;
  final PanchangMonth? month;
  final bool isShuklaPaksha;
}
