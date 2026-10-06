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

/// The current category filter on the library screen. Null means "All".
final aartiCategoryProvider = StateProvider<String?>((ref) => null);

/// The collection filtered by the current category and search query (title,
/// first line, or deity).
final filteredAartiListProvider = Provider<List<Aarti>>((ref) {
  var items = ref.watch(aartiListProvider).valueOrNull ?? const <Aarti>[];

  final category = ref.watch(aartiCategoryProvider);
  if (category != null) {
    items =
        items.where((a) => a.category == category).toList(growable: false);
  }

  final query = ref.watch(aartiQueryProvider).trim().toLowerCase();
  if (query.isNotEmpty) {
    items = items.where((a) {
      return a.title.toLowerCase().contains(query) ||
          a.firstLine.toLowerCase().contains(query) ||
          a.deity.toLowerCase().contains(query);
    }).toList(growable: false);
  }

  return items;
});

/// Look up a single aarti by id from the loaded collection.
final aartiByIdProvider = Provider.family<Aarti?, String>((ref, id) {
  final all = ref.watch(aartiListProvider).valueOrNull ?? const <Aarti>[];
  for (final a in all) {
    if (a.id == id) return a;
  }
  return null;
});
