import 'package:flutter/material.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';

/// Attribution for the open data Kotoba is built on. These licences require it.
class CreditsPage extends StatelessWidget {
  const CreditsPage({super.key});

  static List<_Source> get _sources => [
    _Source(
      tr.creditKanjiWords,
      'KANJIDIC2 and JMdict',
      tr.creditKanjiWordsBody,
      'CC BY-SA 4.0',
      'edrdg.org/edrdg/licence.html',
    ),
    _Source(
      tr.creditStrokeOrder,
      'KanjiVG',
      tr.creditStrokeBody,
      'CC BY-SA 3.0',
      'kanjivg.tagaini.net',
    ),
    _Source(
      tr.creditSentences,
      'Tatoeba',
      tr.creditSentencesBody,
      'CC BY 2.0 FR',
      'tatoeba.org',
    ),
    _Source(
      tr.creditTypeface,
      'Shippori Mincho',
      tr.creditTypefaceBody,
      'SIL Open Font License 1.1',
      'fonts.google.com/specimen/Shippori+Mincho',
    ),
    _Source(
      tr.creditKana,
      'M PLUS 1 Code',
      tr.creditKanaBody,
      'SIL Open Font License 1.1',
      'github.com/coz-m/MPLUS_FONTS',
    ),
    _Source(
      tr.creditMono,
      'IBM Plex Mono',
      tr.creditMonoBody,
      'SIL Open Font License 1.1',
      'github.com/IBM/plex',
    ),
    _Source(
      tr.creditSrs,
      'FSRS',
      tr.creditSrsBody,
      'MIT',
      'github.com/open-spaced-repetition',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          tr.credits.toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 64),
            children: [
              Text(
                tr.creditsIntro,
                style: KText.serif(
                  size: 20,
                  weight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 36),
              for (final s in _sources) _SourceCard(s),
              const SizedBox(height: 8),
              Text(
                tr.creditsLicenceNote,
                style: KText.mono(
                  size: 11,
                  color: KColors.inkSoft,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Source {
  final String role, name, by, licence, url;
  const _Source(this.role, this.name, this.by, this.licence, this.url);
}

class _SourceCard extends StatelessWidget {
  final _Source s;
  const _SourceCard(this.s);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(22),
      decoration: paperDecoration(shadowOffset: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.role.toUpperCase(),
            style: KText.label(color: KColors.vermilion, size: 10),
          ),
          const SizedBox(height: 6),
          Text(s.name, style: KText.serif(size: 22, weight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(s.by, style: KText.serif(size: 15, height: 1.45)),
          const SizedBox(height: 8),
          Text(
            s.licence,
            style: KText.serif(
              size: 14,
              color: KColors.inkSoft,
              style: FontStyle.italic,
            ),
          ),
          SelectableText(
            s.url,
            style: KText.serif(size: 13, color: KColors.inkFaint),
          ),
        ],
      ),
    );
  }
}
