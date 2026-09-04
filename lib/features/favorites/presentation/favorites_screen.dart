import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../aarti/application/aarti_providers.dart';
import '../application/favorites_controller.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l = L.of(context);
    final favIds = ref.watch(favoritesProvider);
    final all = ref.watch(aartiListProvider).valueOrNull ?? const [];
    final favorites = all.where((a) => favIds.contains(a.id)).toList();

    return Scaffold(
      appBar: AppBar(title: Text(l.navFavourites)),
      body: favorites.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  l.favouritesEmpty,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemCount: favorites.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final a = favorites[i];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    title: Text(
                      a.title,
                      style: devanagariTitleStyle(
                        color: theme.colorScheme.onSurface,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Text(
                      a.firstLine,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: devanagariStyle(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        fontSize: 13,
                        height: 1.3,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.go('/aarti/${a.id}'),
                  ),
                );
              },
            ),
    );
  }
}
