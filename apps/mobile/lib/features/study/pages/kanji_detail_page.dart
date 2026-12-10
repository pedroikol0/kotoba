import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../widgets/speak_button.dart';
import '../widgets/stroke_order_view.dart';

class KanjiDetailPage extends StatelessWidget {
  final Kanji kanji;

  const KanjiDetailPage({super.key, required this.kanji});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          KIconButton(
            icon: Icons.close,
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                _buildHeader(),
                const SizedBox(height: 36),
                _buildSection('MEANINGS', _buildMeanings()),
                _buildSection('READINGS', _buildReadings()),
                _buildSection('COMMON WORDS', _buildWords()),
                _buildSection('EXAMPLES', _buildExamples()),
                _buildSection('STROKE ORDER', _buildStrokeOrder()),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: paperDecoration(
        color: Color.lerp(KColors.level(kanji.jlpt), KColors.card, 0.55)!,
        radius: 22,
        shadowOffset: 5,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                kanji.kanji,
                style: KText.serif(
                  size: 88,
                  weight: FontWeight.w500,
                  height: 1,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                kanji.mainReading,
                style: KText.serif(
                  size: 22,
                  color: KColors.inkSoft,
                  style: FontStyle.italic,
                ),
              ),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildBadge('JLPT ${kanji.jlpt}'),
              const SizedBox(height: 12),
              if (kanji.radical.isNotEmpty) ...[
                _buildInfoText('Radical', kanji.radical),
                const SizedBox(height: 4),
              ],
              _buildInfoText('Strokes', '${kanji.strokes}'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: KColors.card,
        borderRadius: BorderRadius.circular(kr(20)),
        border: Border.all(color: KColors.ink.withValues(alpha: 0.2), width: 1),
      ),
      child: Text(text, style: KText.label(color: KColors.ink, size: 10.5)),
    );
  }

  Widget _buildInfoText(String label, String value) {
    return Text(
      '$label  $value',
      style: KText.serif(
        size: 14,
        color: KColors.inkSoft,
        style: FontStyle.italic,
      ),
    );
  }

  Widget _buildSection(String title, Widget child) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 34),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [KSectionLabel(title), const SizedBox(height: 16), child],
      ),
    );
  }

  Widget _buildMeanings() {
    return Text(
      kanji.meanings.join(', '),
      style: KText.serif(size: 24, weight: FontWeight.w500, height: 1.3),
    );
  }

  Widget _buildReadings() {
    Widget group(String label, List<String> items, FontWeight weight) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: KText.serif(
                size: 13,
                color: KColors.inkSoft,
                style: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              items.join(' ・ '),
              style: KText.serif(size: 21, weight: weight),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (kanji.onyomi.isNotEmpty)
          group("On'yomi", kanji.onyomi, FontWeight.w600),
        if (kanji.kunyomi.isNotEmpty)
          group("Kun'yomi", kanji.kunyomi, FontWeight.w400),
      ],
    );
  }

  Widget _buildWords() {
    if (kanji.words.isEmpty) return _empty('No words listed');
    return Column(
      children: kanji.words
          .map(
            (w) => Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: paperDecoration(radius: 14, shadowOffset: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    w.word,
                    style: KText.serif(size: 24, weight: FontWeight.w500),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          w.reading,
                          style: KText.serif(
                            size: 14,
                            color: KColors.inkSoft,
                            style: FontStyle.italic,
                          ),
                        ),
                        Text(w.meaning, style: KText.serif(size: 16)),
                      ],
                    ),
                  ),
                  SpeakButton(w.reading.isNotEmpty ? w.reading : w.word),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildExamples() {
    if (kanji.examples.isEmpty) return _empty('No examples listed');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: kanji.examples
          .map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 3,
                    height: e.reading.isEmpty ? 52 : 76,
                    margin: const EdgeInsets.only(right: 14, top: 2),
                    decoration: BoxDecoration(
                      color: KColors.level(kanji.jlpt),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _highlighted(e.japanese)),
                            SpeakButton(e.japanese, size: 18),
                          ],
                        ),
                        if (e.reading.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            e.reading,
                            style: KText.serif(
                              size: 13,
                              color: KColors.inkFaint,
                              height: 1.4,
                            ),
                          ),
                        ],
                        const SizedBox(height: 4),
                        Text(
                          e.translation,
                          style: KText.serif(
                            size: 15,
                            color: KColors.inkSoft,
                            height: 1.4,
                            style: FontStyle.italic,
                          ),
                        ),
                        if (e.tatoebaId != null) ...[
                          const SizedBox(height: 3),
                          Text(
                            'Tatoeba #${e.tatoebaId}',
                            style: KText.label(
                              color: KColors.inkFaint,
                              size: 9,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  /// The sentence with the kanji being studied picked out in vermilion.
  Widget _highlighted(String sentence) {
    final base = KText.serif(size: 19, height: 1.4);
    return Text.rich(
      TextSpan(
        children: [
          for (final ch in sentence.characters)
            TextSpan(
              text: ch,
              style: ch == kanji.kanji
                  ? base.copyWith(
                      color: KColors.vermilion,
                      fontWeight: FontWeight.w700,
                    )
                  : base,
            ),
        ],
      ),
    );
  }

  Widget _empty(String text) => Text(
    text,
    style: KText.serif(
      size: 15,
      color: KColors.inkFaint,
      style: FontStyle.italic,
    ),
  );

  Widget _buildStrokeOrder() {
    if (kanji.strokePaths.isEmpty) return _buildStrokeOrderPlaceholder();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: paperDecoration(radius: 16, shadowOffset: 3),
      child: Center(
        child: StrokeOrderView(
          key: ValueKey(kanji.kanji),
          paths: kanji.strokePaths,
        ),
      ),
    );
  }

  Widget _buildStrokeOrderPlaceholder() {
    return Container(
      width: double.infinity,
      height: 150,
      decoration: BoxDecoration(
        color: KColors.card.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(kr(16)),
        border: Border.all(color: KColors.borderColor, width: kt.border),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.brush_outlined, color: KColors.inkFaint, size: 30),
            const SizedBox(height: 8),
            Text(
              'No stroke data for this kanji',
              style: KText.serif(
                size: 14,
                color: KColors.inkFaint,
                style: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
