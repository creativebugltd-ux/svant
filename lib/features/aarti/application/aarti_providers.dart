import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/aarti_repository.dart';
import '../domain/aarti.dart';

final aartiRepositoryProvider = Provider<AartiRepository>(
  (ref) => const AartiRepository(),
);

/// The full collection, loaded once from the bundled asset.
final aartiListProvider = FutureProvider<List<Aarti>>(
  (ref) => ref.watch(aartiRepositoryProvider).loadAll(),
);

/// The current search query on the library screen.
final aartiQueryProvider = StateProvider<String>((ref) => '');

/// The collection filtered by the current query (title, first line, or deity).
final filteredAartiListProvider = Provider<List<Aarti>>((ref) {
  final all = ref.watch(aartiListProvider).valueOrNull ?? const <Aarti>[];
  final query = ref.watch(aartiQueryProvider).trim().toLowerCase();
  if (query.isEmpty) return all;
  return all.where((a) {
    return a.title.toLowerCase().contains(query) ||
        a.firstLine.toLowerCase().contains(query) ||
        a.deity.toLowerCase().contains(query);
  }).toList(growable: false);
});

/// Look up a single aarti by id from the loaded collection.
final aartiByIdProvider = Provider.family<Aarti?, String>((ref, id) {
  final all = ref.watch(aartiListProvider).valueOrNull ?? const <Aarti>[];
  for (final a in all) {
    if (a.id == id) return a;
  }
  return null;
});
