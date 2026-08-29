/// A single devotional text — an aarti, stotra, or mantra.
class Aarti {
  final String id;
  final String title;
  final String deity;
  final String category;
  final String language;
  final String firstLine;
  final String text;

  const Aarti({
    required this.id,
    required this.title,
    required this.deity,
    required this.category,
    required this.language,
    required this.firstLine,
    required this.text,
  });

  factory Aarti.fromJson(Map<String, dynamic> json) {
    return Aarti(
      id: json['id'] as String,
      title: json['title'] as String,
      deity: json['deity'] as String? ?? '',
      category: json['category'] as String? ?? 'aarti',
      language: json['language'] as String? ?? 'mr',
      firstLine: json['firstLine'] as String? ?? '',
      text: json['text'] as String? ?? '',
    );
  }
}
