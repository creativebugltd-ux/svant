import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/brand/svant_brand.dart';
import '../../../core/theme/app_theme.dart';

/// About Svānt — the meaning of the name, the inspiration, how to get in touch,
/// and a place to suggest improvements.
class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  // Placeholder — swap for the real address once it's set up.
  static const _contactEmail = 'hello@svant.app';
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
        const SnackBar(content: Text('Thank you — that means a lot.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(title: const Text('About Svānt')),
      body: ListView(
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
                Text('स्वान्त', style: devanagariStyle(color: ink, fontSize: 30)),
                const SizedBox(height: 8),
                _Body(
                  'Svānt (svānta) means "one’s own inner heart — one’s inmost self." '
                  'It joins sva, "one’s own," with anta, "the innermost part."',
                ),
                _Body(
                  'In the opening of the Rāmcaritmānas, Tulsidas says he tells the story '
                  'svāntaḥ sukhāya — "for the joy of his own heart." That is the whole idea of '
                  'the app in three words.',
                ),
                _Body(
                  'The final vowel is dropped the way it is across northern India — Rām, not '
                  'Rāma — so the name is spoken "Svānt," and the accented ā is set in gold.',
                ),
              ],
            ),
          ),

          _Section(
            title: 'The inspiration',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Body(
                  'Aarti is the offering of light. Every evening, in temples and in homes, a '
                  'small flame is circled before the divine — and the same light is understood '
                  'to burn within.',
                ),
                _Body(
                  'Svānt is built around that idea. It gathers the aartis, stotras and mantras '
                  'of the Sanatan tradition, the meaning behind the words, and the rhythm of the '
                  'festival year — quietly, without noise, and free of ads on the pages where you '
                  'actually pray.',
                ),
                _Body(
                  'It began as a small Marathi collection that a few thousand people kept asking '
                  'to grow. This is that, rebuilt to last.',
                ),
              ],
            ),
          ),

          _Section(
            title: 'Contact',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Body('Questions, corrections to a text, or partnership ideas — write to us.'),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => _mail(),
                    icon: const Icon(Icons.mail_outline, size: 18),
                    label: const Text(_contactEmail),
                  ),
                ),
              ],
            ),
          ),

          _Section(
            title: 'Suggest an improvement',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Body('What would make Svānt better for you? A text you want added, '
                    'something confusing, anything at all.'),
                const SizedBox(height: 12),
                TextField(
                  controller: _feedback,
                  minLines: 3,
                  maxLines: 6,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Your suggestion…',
                  ),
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
            padding: const EdgeInsets.only(top: 6, bottom: 10),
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
