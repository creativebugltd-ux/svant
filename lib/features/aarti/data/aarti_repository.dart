import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../domain/aarti.dart';

/// Loads the bundled aarti collection. In a later phase this moves behind a
/// remote source so content can update without an app release.
class AartiRepository {
  const AartiRepository();

  static const _assetPath = 'assets/data/aartis.json';

  Future<List<Aarti>> loadAll() async {
    final raw = await rootBundle.loadString(_assetPath);
    final decoded = json.decode(raw) as List<dynamic>;
    return decoded
        .map((e) => Aarti.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
  }
}
