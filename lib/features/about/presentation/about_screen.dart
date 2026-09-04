import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/brand/svant_icons.dart';
import '../../../core/brand/svant_pattern.dart';
import '../../../core/theme/app_theme.dart';

/// About Svānt — the meaning of the name, the inspiration, how to get in touch,
/// and a place to help make the app better.
class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  static const _contactEmail = 'CBLDevTeam@gmail.com';
  final _feedback = TextEditingController();

  @override
  void dispose() {
    _feedback.dispose();
    super.dispose();
  }

  Future<void> _mail({String subject = 'Svānt', String body = ''}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: _contactEmail,
      query: _encodeQuery({'subject': subject, if (body.isNotEmpty) 'body': body}),
    );
    final ok = await launchUrl(uri);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Write to us at $_contactEmail')),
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
    await _mail(subject: 'Svānt — a suggestion', body: text);
    if (mounted) {
      _feedback.clear();
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thank you — we read everything.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(title: const Text('About Svānt')),
      body: Stack(
        children: [
          Positioned.fill(
            child: SvantPattern(color: ink, opacity: 0.03),
          ),
          ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          const SizedBox(height: 8),
          Center(child: SvantLockup(axis: Axis.vertical, markSize: 64, fontSize: 34)),
          const SizedBox(height: 14),
          Center(
            child: Text(
              'a daily return to your own inner light',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: ink.withValues(alpha: 0.65),
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: 34),

          _Section(
            title: 'The meaning',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('स्वान्त्', style: devanagariStyle(color: ink, fontSize: 30)),
                const SizedBox(height: 10),
                _Body('Svānt speaks to the inner heart — the inmost self, the place within.'),
                _Body(
                  "There is a beautiful echo of the word in the opening of Tulsidas's "
                  'Rāmcaritmānas, where he describes telling the story '
                  'svāntaḥ sukhāya — for the joy of his own heart.',
                ),
                _Body(
                  'That idea sits at the heart of Svānt: practice does not always begin '
                  'with seeking something outside ourselves. Sometimes it begins by '
                  'returning within.',
                ),
                _Body(
                  'The ā is deliberately retained in the name, and in our identity it is '
                  'always set in gold.',
                ),
              ],
            ),
          ),

          _Section(
            title: 'The inspiration',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Body('Aarti is an offering of light.'),
                _Body(
                  'Every evening, a small flame is lifted before the divine. But the '
                  'gesture points to something deeper too: the light we offer outward is '
                  'also a light we tend within.',
                ),
                _Body('Svānt is a place to return to that practice.'),
                _Body(
                  'It brings together the aartis, stotras and mantras of the Sanātana '
                  'tradition, with their meanings, pronunciations and stories, alongside '
                  'the rhythm of the festival year.',
                ),
                _Lines(const ['No noise.', 'No advertising between you and the prayer.']),
                _Body(
                  'Just the words, the meaning and the practice — made easier to return '
                  'to, every day.',
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'Svānt is the inner light you tend.',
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
            title: 'What Svānt stands for',
            child: Column(
              children: const [
                _Value(SvantIconData.rooted, 'Rooted',
                    'In tradition, not trapped by nostalgia.'),
                _Value(SvantIconData.authentic, 'Authentic',
                    'Plain-spoken. No claims, no pretense.'),
                _Value(SvantIconData.crafted, 'Crafted',
                    'Material, detail and meaning.'),
                _Value(SvantIconData.calm, 'Calm',
                    'Quiet confidence. Deep, not loud.'),
                _Value(SvantIconData.forAll, 'For all',
                    "For today's seeker. For the world."),
              ],
            ),
          ),

          _Section(
            title: 'Get in touch',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Lines(const [
                  'A correction to a text.',
                  'A question.',
                  'A partnership idea.',
                  'Or simply something you think we should know.',
                ]),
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
            title: 'Help make Svānt better',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Body('What would you like to see here?'),
                _Lines(const [
                  'A text you want us to add?',
                  "Something that isn't clear?",
                  'A feature that would make your practice easier?',
                ]),
                _Body('Tell us. We read everything.'),
                const SizedBox(height: 10),
                TextField(
                  controller: _feedback,
                  minLines: 3,
                  maxLines: 6,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(hintText: 'Your message…'),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton(
                    onPressed: _sendFeedback,
                    child: const Text('Send'),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Center(
            child: Text(
              'Svānt · v1.0.0',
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
    final style =
        Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [for (final l in lines) Text(l, style: style)],
      ),
    );
  }
}
