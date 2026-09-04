import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/brand/svant_icons.dart';
import '../../../core/brand/svant_pattern.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

/// About Svānt — the meaning of the name, the inspiration, our values, how to
/// get in touch, a feedback box, and the language switch.
class AboutScreen extends ConsumerStatefulWidget {
  const AboutScreen({super.key});

  @override
  ConsumerState<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends ConsumerState<AboutScreen> {
  static const _contactEmail = 'CBLDevTeam@gmail.com';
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
    final l = L.of(context);
    final activeCode = (ref.watch(localeProvider) ??
            Localizations.localeOf(context))
        .languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l.aboutTitle)),
      body: Stack(
        children: [
          Positioned.fill(child: SvantPattern(color: ink, opacity: 0.03)),
          ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
            children: [
              const SizedBox(height: 8),
              Center(
                child: SvantLockup(
                  axis: Axis.vertical,
                  markSize: 64,
                  fontSize: 34,
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Text(
                  l.tagline,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: ink.withValues(alpha: 0.65),
                    letterSpacing: 0.4,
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
              const SizedBox(height: 30),

              _Section(
                title: l.secMeaning,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('स्वान्त्',
                        style: devanagariStyle(color: ink, fontSize: 30)),
                    const SizedBox(height: 10),
                    _Body(l.meaning1),
                    _Body(l.meaning2),
                    _Body(l.meaning3),
                    _Body(l.meaning4),
                  ],
                ),
              ),

              _Section(
                title: l.secInspiration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Body(l.inspiration1),
                    _Body(l.inspiration2),
                    _Body(l.inspiration3),
                    _Body(l.inspiration4),
                    _Lines([l.inspirationNoNoise, l.inspirationNoAds]),
                    _Body(l.inspiration6),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        l.inspirationClose,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          height: 1.6,
                          fontStyle: FontStyle.italic,
                          color: ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              _Section(
                title: l.secValues,
                child: Column(
                  children: [
                    _Value(SvantIconData.rooted, l.valRooted, l.valRootedDesc),
                    _Value(SvantIconData.authentic, l.valAuthentic,
                        l.valAuthenticDesc),
                    _Value(SvantIconData.crafted, l.valCrafted, l.valCraftedDesc),
                    _Value(SvantIconData.calm, l.valCalm, l.valCalmDesc),
                    _Value(SvantIconData.forAll, l.valForAll, l.valForAllDesc),
                  ],
                ),
              ),

              _Section(
                title: l.secContact,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Lines([l.contact1, l.contact2, l.contact3, l.contact4]),
                    const SizedBox(height: 6),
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

              _Section(
                title: l.secFeedback,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Body(l.feedbackQuestion),
                    _Lines([l.feedback1, l.feedback2, l.feedback3]),
                    _Body(l.feedbackClose),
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

              const SizedBox(height: 20),
              Center(
                child: Text(
                  l.appVersion,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: ink.withValues(alpha: 0.45),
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

class _Value extends StatelessWidget {
  const _Value(this.icon, this.label, this.description);

  final SvantIconData icon;
  final String label;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: SvantIcon(icon, size: 22, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontSize: 11.5,
                    letterSpacing: 1.4,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
                    height: 1.5,
                  ),
                ),
              ],
            ),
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
      padding: const EdgeInsets.only(bottom: 30),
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
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.62),
      ),
    );
  }
}

/// A tight stack of short lines, as in the source copy.
class _Lines extends StatelessWidget {
  const _Lines(this.lines);

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [for (final line in lines) Text(line, style: style)],
      ),
    );
  }
}
