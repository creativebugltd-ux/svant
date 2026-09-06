import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/brand/svant_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../application/panchang_providers.dart';

/// A slim top stripe: the day, and the day's panchang note — a festival when
/// there is one, otherwise the lunar month and paksha.
class PanchangStripe extends ConsumerWidget {
  const PanchangStripe({super.key});

  // DateTime.weekday is 1 (Mon) … 7 (Sun).
  static const _weekdayEn = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
  static const _weekdayMr = ['सोम', 'मंगळ', 'बुध', 'गुरु', 'शुक्र', 'शनि', 'रवि'];
  static const _gregEn = [
    'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', //
    'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'
  ];
  static const _gregMr = [
    'जाने', 'फेब्रु', 'मार्च', 'एप्रि', 'मे', 'जून', //
    'जुलै', 'ऑग', 'सप्टें', 'ऑक्टो', 'नोव्हें', 'डिसें'
  ];
  static const _devDigits = ['०', '१', '२', '३', '४', '५', '६', '७', '८', '९'];

  static String _num(int n, bool mr) => mr
      ? n.toString().split('').map((c) => _devDigits[int.parse(c)]).join()
      : '$n';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l = L.of(context);
    final mr = Localizations.localeOf(context).languageCode == 'mr';
    final soft = theme.colorScheme.onSurface.withValues(alpha: 0.62);

    final now = DateTime.now();
    final left = '${(mr ? _weekdayMr : _weekdayEn)[now.weekday - 1]}'
        '  ·  ${_num(now.day, mr)} ${(mr ? _gregMr : _gregEn)[now.month - 1]}';

    final today = ref.watch(panchangTodayProvider);
    String? right;
    var festive = false;
    if (today != null) {
      final f = today.festival;
      final m = today.month;
      if (f != null) {
        right = f.name(mr ? 'mr' : 'en');
        festive = true;
      } else if (m != null) {
        right = l.panchangMonthPaksha(
          m.name(mr ? 'mr' : 'en'),
          today.isShuklaPaksha ? l.pakshaShukla : l.pakshaKrishna,
        );
      }
    }

    TextStyle plain([Color? c]) => mr
        ? devanagariStyle(color: c ?? soft, fontSize: 12, height: 1.15)
        : theme.textTheme.labelLarge!.copyWith(
            fontSize: 11.5,
            letterSpacing: 0.8,
            fontWeight: FontWeight.w500,
            color: c ?? soft,
          );

    final strong = mr
        ? devanagariStyle(
            color: theme.colorScheme.primary,
            fontSize: 12.5,
            height: 1.15,
            weight: FontWeight.w500,
          )
        : theme.textTheme.labelLarge!.copyWith(
            fontSize: 12,
            letterSpacing: 0.4,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.primary,
          );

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
          Text(left, style: plain()),
          if (right != null) ...[
            const SizedBox(width: 10),
            Text('·', style: plain()),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: festive ? strong : plain(),
              ),
            ),
          ] else
            const Spacer(),
        ],
      ),
    );
  }
}
