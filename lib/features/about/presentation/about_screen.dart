import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/brand/svant_icons.dart';
import '../../../core/brand/svant_pattern.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

/// About Svānt — the name, why it was made, how to reach us, a feedback box,
/// and the language switch.
class AboutScreen extends ConsumerStatefulWidget {
  const AboutScreen({super.key});

  @override
  ConsumerState<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends ConsumerState<AboutScreen> {
  static const _contactEmail = 'creativebugltd@gmail.com';
  final _feedback = TextEditingController();

  @override
  void dispose() {
    _feedback.dispose();
    super.dispose();
  }

  Future<void> _mail({String subject = 'Svant', String body = ''}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: _contactEmail,
      query: _encodeQuery(
        {'subject': subject, if (body.isNotEmpty) 'body': body},
      ),
    );
    final ok = await launchUrl(uri);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(L.of(context).contactFallback(_contactEmail))),
      );
    }
  }

  static String _encodeQuery(Map<String, String> params) => params.entries
      .map((e) =>
          '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
      .join('&');

  Future<void> _sendFeedback() async {
    final text = _feedback.text.trim();
    if (text.isEmpty) return;
    await _mail(subject: 'Svant — a suggestion', body: text);
    if (mounted) {
      _feedback.clear();
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(L.of(context).feedbackThanks)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSurface;
    final gold = theme.colorScheme.primary;
    final l = L.of(context);
    final activeCode =
        (ref.watch(localeProvider) ?? Localizations.localeOf(context))
            .languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l.aboutTitle)),
      body: Stack(
        children: [
          Positioned.fill(child: SvantPattern(color: ink, opacity: 0.03)),
          ListView(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 44),
            children: [
              const SizedBox(height: 10),
              Center(
                child: SvantLockup(
                  axis: Axis.vertical,
                  markSize: 62,
                  fontSize: 32,
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  l.nameGloss,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: ink.withValues(alpha: 0.6),
                    letterSpacing: 0.4,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: Text(l.langEnglish),
                      selected: activeCode == 'en',
                      onSelected: (_) => ref
                          .read(localeProvider.notifier)
                          .setLocale(const Locale('en')),
                    ),
                    ChoiceChip(
                      label: Text(l.langMarathi),
                      selected: activeCode == 'mr',
                      onSelected: (_) => ref
                          .read(localeProvider.notifier)
                          .setLocale(const Locale('mr')),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 34),

              // ---- The name ----
              _Section(
                title: l.secName,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('स्वान्त्',
                        style: devanagariStyle(color: ink, fontSize: 32)),
                    const SizedBox(height: 12),
                    _Body(l.name1),
                    _Body(l.name2),
                    _Body(l.name3),
                    const SizedBox(height: 6),
                    _Turn(lines: [l.name4, l.nameTurn1, l.nameTurn2]),
                  ],
                ),
              ),

              // ---- Why we made it ----
              _Section(
                title: l.secWhy,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Body(l.why1),
                    _Body(l.why2),
                    _Body(l.why3),
                    _Body(l.why4),
                    const SizedBox(height: 4),
                    Text(
                      l.whyNoNoise,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: ink,
                        height: 1.5,
                      ),
                    ),
                    Text(
                      l.whyNothingBetween,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: ink,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _Body(l.why6),
                  ],
                ),
              ),

              // ---- Write to us ----
              _Section(
                title: l.secWrite,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Body(l.writeIntro),
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () => _mail(),
                        icon: const SvantIcon(SvantIconData.mail, size: 18),
                        label: const Text(_contactEmail),
                      ),
                    ),
                  ],
                ),
              ),

              // ---- Help it grow ----
              _Section(
                title: l.secGrow,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Body(l.growQuestion),
                    _Lines([l.grow1, l.grow2, l.grow3]),
                    _Body(l.growClose),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _feedback,
                      minLines: 3,
                      maxLines: 6,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(hintText: l.feedbackHint),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton(
                        onPressed: _sendFeedback,
                        child: Text(l.sendButton),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),
              Center(
                child: Text(
                  l.closingLine,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: gold,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Center(
                child: Text(
                  l.appVersion,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: ink.withValues(alpha: 0.42),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The reframe: a short emphasised line, then two lines that pivot inward.
class _Turn extends StatelessWidget {
  const _Turn({required this.lines});

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.primary;
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 4),
      padding: const EdgeInsets.only(left: 14),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: gold, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lines[0],
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.55,
              fontStyle: FontStyle.italic,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          for (final line in lines.skip(1))
            Text(
              line,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: theme.textTheme.labelLarge?.copyWith(
              fontSize: 12,
              letterSpacing: 1.6,
              color: theme.colorScheme.primary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 12),
            child: Divider(color: theme.dividerColor, height: 1),
          ),
          child,
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.62),
      ),
    );
  }
}

/// A tight stack of short lines.
class _Lines extends StatelessWidget {
  const _Lines(this.lines);

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.55);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [for (final line in lines) Text(line, style: style)],
      ),
    );
  }
}
