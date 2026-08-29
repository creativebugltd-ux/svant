// One-off migration: converts the legacy Android app's res/values string-arrays
// (tool/legacy/arritems.xml) into assets/data/aartis.json.
//
// Run from the project root:
//   dart run tool/import_legacy_aartis.dart
//
// Kept in the repo so the seed content is reproducible and auditable.

import 'dart:convert';
import 'dart:io';

void main() {
  final xml = File('tool/legacy/arritems.xml').readAsStringSync();

  final names = _array(xml, 'aartinames');
  final descs = _array(xml, 'aartidesc');
  final texts = _array(xml, 'aartitext');

  if (names.length != texts.length) {
    stderr.writeln('Warning: ${names.length} names but ${texts.length} texts.');
  }

  final out = <Map<String, dynamic>>[];
  for (var i = 0; i < names.length; i++) {
    final rawTitle = names[i].trim();
    final title = _stripLeadingNumber(rawTitle);

    // Skip the legacy "contact" entry — not a devotional text.
    if (title.contains('संपर्क')) continue;

    final text = _cleanBody(i < texts.length ? texts[i] : '');
    if (text.isEmpty) continue;

    final firstLine = i < descs.length && descs[i].trim().isNotEmpty
        ? descs[i].trim()
        : text.split('\n').firstWhere((l) => l.trim().isNotEmpty, orElse: () => '');

    out.add({
      'id': 'a${(i + 1).toString().padLeft(2, '0')}',
      'title': title,
      'deity': _deity(title),
      'category': _category(title),
      'language': 'mr',
      'firstLine': firstLine,
      'text': text,
    });
  }

  final json = const JsonEncoder.withIndent('  ').convert(out);
  File('assets/data/aartis.json').writeAsStringSync('$json\n');
  stdout.writeln('Wrote ${out.length} entries to assets/data/aartis.json');
}

/// Extracts the `<item>` values of a named `<string-array>`.
List<String> _array(String xml, String name) {
  final block = RegExp(
    '<string-array name="$name">(.*?)</string-array>',
    dotAll: true,
  ).firstMatch(xml);
  if (block == null) return const [];
  return RegExp('<item>(.*?)</item>', dotAll: true)
      .allMatches(block.group(1)!)
      .map((m) => _unescape(m.group(1)!))
      .toList();
}

String _unescape(String s) => s
    .replaceAll('&amp;', '&')
    .replaceAll('&lt;', '<')
    .replaceAll('&gt;', '>')
    .replaceAll('&quot;', '"')
    .replaceAll('&apos;', "'");

/// The legacy texts prefix every line with a literal "\n" token and indent with
/// tabs. That leading token leaves a phantom blank line between every verse line,
/// while a genuine stanza break shows up in the source as an empty line (two or
/// more blanks in a row once split). So: a run of one blank is the artifact and
/// is dropped; a run of two or more is a real stanza break and becomes one blank.
String _cleanBody(String raw) {
  final lines = raw
      .replaceAll('\t', '')
      .replaceAll(r'\n', '\n')
      .split('\n')
      .map((l) => l.trim())
      .toList();

  final buf = <String>[];
  var blankRun = 0;
  for (final line in lines) {
    if (line.isEmpty) {
      blankRun++;
      continue;
    }
    if (buf.isNotEmpty && blankRun >= 2) buf.add('');
    blankRun = 0;
    buf.add(line);
  }
  return buf.join('\n');
}

String _stripLeadingNumber(String title) =>
    title.replaceFirst(RegExp(r'^[०-९0-9]+[.\s:।]*'), '').trim();

const _deityMap = <String, String>{
  'गणेश': 'Ganesha',
  'गणपती': 'Ganesha',
  'गणपति': 'Ganesha',
  'गजानन': 'Ganesha',
  'शंकर': 'Shiva',
  'शिव': 'Shiva',
  'कालभैरव': 'Shiva',
  'विठ्ठल': 'Vitthal',
  'विष्णु': 'Vishnu',
  'विष्णो': 'Vishnu',
  'सत्यनारायण': 'Vishnu',
  'व्यंकटेश': 'Vishnu',
  'नृसिंह': 'Vishnu',
  'दत्त': 'Dattatreya',
  'शनि': 'Shani',
  'हनुम': 'Hanuman',
  'मारुती': 'Hanuman',
  'राम': 'Rama',
  'कृष्ण': 'Krishna',
  'दुर्ग': 'Devi',
  'देवी': 'Devi',
  'लक्ष्मी': 'Devi',
  'नवरात्र': 'Devi',
  'अंब': 'Devi',
  'सूर्य': 'Surya',
  'नवग्रह': 'Navagraha',
  'साई': 'Sai Baba',
  'ज्ञानदेव': 'Dnyaneshwar',
  'पसायदान': 'Dnyaneshwar',
  'तुकाराम': 'Tukaram',
  'समर्थ': 'Swami Samarth',
  'खंडेराय': 'Khandoba',
};

String _deity(String title) {
  for (final entry in _deityMap.entries) {
    if (title.contains(entry.key)) return entry.value;
  }
  return '';
}

String _category(String title) {
  if (title.contains('आरत') || title.contains('आरती')) return 'aarti';
  if (title.contains('चालीसा')) return 'chalisa';
  if (title.contains('स्तोत्र') ||
      title.contains('ष्टक') ||
      title.contains('स्तवन') ||
      title.contains('स्तुती') ||
      title.contains('सूक्त')) {
    return 'stotra';
  }
  if (title.contains('अथर्वशीर्ष') ||
      title.contains('पुष्पांजली') ||
      title.contains('मंत्र')) {
    return 'mantra';
  }
  return 'other';
}
