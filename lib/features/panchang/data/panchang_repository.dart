import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../domain/panchang.dart';

class PanchangRepository {
  const PanchangRepository();

  static const _asset = 'assets/data/panchang.json';

  Future<PanchangData> load() async {
    final raw = await rootBundle.loadString(_asset);
    return PanchangData.fromJson(json.decode(raw) as Map<String, dynamic>);
  }
}
