import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/brand/svant_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../favorites/application/favorites_controller.dart';
import '../application/aarti_providers.dart';

class AartiDetailScreen extends ConsumerStatefulWidget {
  const AartiDetailScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<AartiDetailScreen> createState() => _AartiDetailScreenState();
}

class _AartiDetailScreenState extends ConsumerState<AartiDetailScreen> {
  double _fontSize = 20;

  @override
  Widget build(BuildContext context) {
    final aarti = ref.watch(aartiByIdProvider(widget.id));
    final theme = Theme.of(context);
    final l = L.of(context);

    if (aarti == null) {
      return Scaffold(
        appBar: AppBar(leading: const _BackButton()),
        body: Center(child: Text(l.notFound)),
      );
    }

    final isFav = ref.watch(favoritesProvider).contains(aarti.id);

    return Scaffold(
      appBar: AppBar(
        leading: const _BackButton(),
        title: Text(
          aarti.title,
          style: devanagariTitleStyle(
            color: theme.colorScheme.onSurface,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            tooltip: isFav ? l.removeFavourite : l.addFavourite,
            icon: SvantIcon(
              isFav ? SvantIconData.heartFilled : SvantIconData.heart,
              size: 22,
              color: isFav
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface,
            ),
            onPressed: () =>
                ref.read(favoritesProvider.notifier).toggle(aarti.id),
          ),
        ],
      ),
      body: Column(
        children: [
          _ReadingControls(
            fontSize: _fontSize,
            onChanged: (v) => setState(() => _fontSize = v),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    aarti.deity.toUpperCase(),
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: 11,
                      letterSpacing: 1.4,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SelectableText(
                    aarti.text,
                    style: devanagariStyle(
                      color: theme.colorScheme.onSurface,
                      fontSize: _fontSize,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadingControls extends StatelessWidget {
  const _ReadingControls({required this.fontSize, required this.onChanged});

  final double fontSize;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const SvantIcon(SvantIconData.textSmall, size: 18),
          Expanded(
            child: Slider(
              min: 16,
              max: 34,
              value: fontSize,
              onChanged: onChanged,
            ),
          ),
          const SvantIcon(SvantIconData.textLarge, size: 26),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go('/');
        }
      },
    );
  }
}
