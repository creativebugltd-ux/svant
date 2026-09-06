import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/panchang_repository.dart';
import '../domain/panchang.dart';

final panchangRepositoryProvider =
    Provider<PanchangRepository>((_) => const PanchangRepository());

final panchangDataProvider = FutureProvider<PanchangData>(
  (ref) => ref.watch(panchangRepositoryProvider).load(),
);

/// Today's panchang facts, or `null` until the bundled data has loaded.
final panchangTodayProvider = Provider<PanchangToday?>((ref) {
  final data = ref.watch(panchangDataProvider).valueOrNull;
  if (data == null) return null;
  final now = DateTime.now();
  return data.resolve(DateTime(now.year, now.month, now.day));
});
