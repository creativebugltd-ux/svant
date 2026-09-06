import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/brand/svant_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../application/panchang_providers.dart';

/// A slim top stripe: the day, and the day's panchang note — an utsav / vrat
/// when there is one (with chandroday time where it matters), otherwise the
/// lunar month and paksha. Always Marathi.
class PanchangStripe extends ConsumerWidget {
  const PanchangStripe({super.key});

  // DateTime.weekday is 1 (Mon) … 7 (Sun).
  static const _weekday = ['सोम', 'मंगळ', 'बुध', 'गुरु', 'शुक्र', 'शनि', 'रवि'];
  static const _greg = [
    'जाने', 'फेब्रु', 'मार्च', 'एप्रि', 'मे', 'जून', //
    'जुलै', 'ऑग', 'सप्टें', 'ऑक्टो', 'नोव्हें', 'डिसें'
  ];
  static const _digits = ['०', '१', '२', '३', '४', '५', '६', '७', '८', '९'];

  static String _num(int n) =>
      n.toString().split('').map((c) => _digits[int.parse(c)]).join();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final soft = theme.colorScheme.onSurface.withValues(alpha: 0.62);

    final now = DateTime.now();
    final left = '${_weekday[now.weekday - 1]}'
        '  ·  ${_num(now.day)} ${_greg[now.month - 1]}';

    final today = ref.watch(panchangTodayProvider);
    String? right;
    var strong = false;
    if (today != null) {
      final h = today.highlight;
      if (h != null) {
        right = h.mr;
        strong = true;
        if (today.moonrise != null) {
          right = '$right  ·  चंद्रोदय ${_hhmm(today.moonrise!)}';
        }
      } else if (today.month != null) {
        final paksha = today.isShuklaPaksha ? 'शुक्ल पक्ष' : 'कृष्ण पक्ष';
        right = '${today.month!.mr}, $paksha';
      }
    }

    TextStyle base(Color c, {FontWeight w = FontWeight.w400}) =>
        devanagariStyle(color: c, fontSize: 12, height: 1.15, weight: w);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(bottom: BorderSide(color: theme.dividerColor)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 7, 16, 7),
      child: Row(
        children: [
          SvantIcon(SvantIconData.calendar, size: 14, color: soft),
          const SizedBox(width: 8),
          Text(left, style: base(soft)),
          if (right != null) ...[
            const SizedBox(width: 10),
            Text('·', style: base(soft)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: strong
                    ? base(theme.colorScheme.primary, w: FontWeight.w500)
                        .copyWith(fontSize: 12.5)
                    : base(soft),
              ),
            ),
          ] else
            const Spacer(),
        ],
      ),
    );
  }

  /// "21:14" → "२१:१४".
  static String _hhmm(String t) {
    final parts = t.split(':');
    if (parts.length != 2) return t;
    return '${_num(int.tryParse(parts[0]) ?? 0)}:'
        '${parts[1].padLeft(2, '0').split('').map((c) {
      final d = int.tryParse(c);
      return d == null ? c : _digits[d];
    }).join()}';
  }
}
