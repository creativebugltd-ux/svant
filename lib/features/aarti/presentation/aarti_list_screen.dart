import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/brand/svant_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../panchang/presentation/panchang_stripe.dart';
import '../application/aarti_providers.dart';
import '../domain/aarti.dart';

class AartiListScreen extends ConsumerWidget {
  const AartiListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(aartiListProvider);
    final theme = Theme.of(context);
    final l = L.of(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 12,
        title: Row(
          children: [
            SvantMark(size: 26, color: theme.colorScheme.primary),
            const SizedBox(width: 10),
            const SvantWordmark(fontSize: 22),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () =>
                SharePlus.instance.share(ShareParams(text: l.shareMessage)),
            icon: const SvantIcon(SvantIconData.share, size: 21),
            tooltip: l.shareTooltip,
          ),
          IconButton(
            onPressed: () => context.push('/about'),
            icon: const SvantIcon(SvantIconData.info, size: 22),
            tooltip: l.aboutTooltip,
          ),
        ],
      ),
      body: Column(
        children: [
          const PanchangStripe(),
          Expanded(
            child: listAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('${l.libraryLoadError}\n$e',
                      textAlign: TextAlign.center),
                ),
              ),
              data: (_) {
                final results = ref.watch(filteredAartiListProvider);
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                      child: TextField(
                        onChanged: (v) =>
                            ref.read(aartiQueryProvider.notifier).state = v,
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: l.searchHint,
                          prefixIcon: const Padding(
                            padding: EdgeInsets.all(12),
                            child: SvantIcon(SvantIconData.search, size: 20),
                          ),
                          prefixIconConstraints: const BoxConstraints(
                              minWidth: 44, minHeight: 44),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                      child: SizedBox(
                        height: 36,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _CategoryChip(label: l.catAll, value: null),
                            const SizedBox(width: 8),
                            _CategoryChip(label: l.catAarti, value: 'aarti'),
                            const SizedBox(width: 8),
                            _CategoryChip(label: l.catStotra, value: 'stotra'),
                            const SizedBox(width: 8),
                            _CategoryChip(label: l.catMantra, value: 'mantra'),
                            const SizedBox(width: 8),
                            _CategoryChip(
                                label: l.catChalisa, value: 'chalisa'),
                            const SizedBox(width: 8),
                            _CategoryChip(label: l.catOther, value: 'other'),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: results.isEmpty
                          ? Center(
                              child: Text(l.noMatches,
                                  style: theme.textTheme.bodyMedium),
                            )
                          : ListView.separated(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 0, 16, 24),
                              itemCount: results.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, i) =>
                                  _AartiCard(aarti: results[i]),
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends ConsumerWidget {
  const _CategoryChip({required this.label, required this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(aartiCategoryProvider) == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) =>
          ref.read(aartiCategoryProvider.notifier).state = value,
    );
  }
}

class _AartiCard extends StatelessWidget {
  const _AartiCard({required this.aarti});

  final Aarti aarti;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go('/aarti/${aarti.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                aarti.title,
                style: devanagariTitleStyle(
                  color: theme.colorScheme.onSurface,
                  fontSize: 19,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                aarti.firstLine,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: devanagariStyle(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  fontSize: 13,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                aarti.deity.toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  fontSize: 11,
                  letterSpacing: 1.2,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
