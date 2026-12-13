import '../../notebook/save_word_button.dart';
import '../../notebook/notebook_repository.dart';
import '../repositories/kanji_meanings.dart';
import 'package:flutter/material.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../widgets/sentence_text.dart';
import '../widgets/speak_button.dart';
import '../widgets/tap_tip.dart';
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
                const SizedBox(height: 12),
                _buildHeader(context),
                const SizedBox(height: 48),
                _buildSection(
                  tr.sectionMeanings.toUpperCase(),
                  _buildMeanings(),
                ),
                _buildSection(
                  tr.sectionReadings.toUpperCase(),
                  _buildReadings(),
                ),
                _buildSection(
                  tr.sectionCommonWords.toUpperCase(),
                  _buildWords(context),
                ),
                _buildSection(
                  tr.sectionExamples.toUpperCase(),
                  _buildExamples(),
                  hint: tr.tapKanjiHint,
                ),
                _buildSection(
                  tr.sectionStrokeOrder.toUpperCase(),
                  _buildStrokeOrder(),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 440;
    return Container(
      width: double.infinity,
      decoration: paperDecoration(shadowOffset: 6),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: narrow ? 12 : 26,
                vertical: 22,
              ),
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: KColors.ink, width: 2.5),
                ),
              ),
              child: Center(
                child: Text(
                  kanji.kanji,
                  // Display type: already large, so it does not grow.
                  textScaler: TextScaler.noScaling,
                  style: KText.serif(
                    size: narrow ? 72 : 96,
                    weight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(narrow ? 12 : 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    KSticker(
                      tr.jlptLevel(kanji.jlpt),
                      color: KColors.level(kanji.jlpt),
                      size: 11,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      kanji.mainReading,
                      style: KText.serif(size: 24, weight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    if (kanji.radical.isNotEmpty)
                      _buildInfoText(
                        tr.infoRadical.toUpperCase(),
                        kanji.radical,
                      ),
                    _buildInfoText(
                      tr.strokesLabel.toUpperCase(),
                      '${kanji.strokes}',
                    ),
                    if (kanji.unicode != null)
                      _buildInfoText(
                        tr.infoCode.toUpperCase(),
                        'U+${kanji.unicode!.toUpperCase()}',
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          SizedBox(width: 74, child: Text(label, style: KText.label(size: 10))),
          const SizedBox(width: 4),
          Expanded(child: Text(value, style: KText.mono(size: 12))),
        ],
      ),
    );
  }

  Widget _buildSection(String title, Widget child, {String? hint}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 44),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KSectionLabel(title),
          if (hint != null) ...[
            const SizedBox(height: 10),
            Text(
              hint,
              style: KText.mono(
                size: 10.5,
                letterSpacing: 1,
                color: KColors.inkFaint,
              ),
            ),
          ],
          const SizedBox(height: 22),
          child,
        ],
      ),
    );
  }

  Widget _buildMeanings() {
    return Text(
      kanji.localMeanings.join(', '),
      style: KText.serif(size: 28, weight: FontWeight.w700, height: 1.2),
    );
  }

  Widget _buildReadings() {
    Widget group(
      String label,
      String definition,
      List<String> items,
      FontWeight weight,
    ) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label.toUpperCase(), style: KText.label(size: 10)),
            const SizedBox(height: 4),
            Text(
              definition,
              style: KText.serif(
                size: 13,
                color: KColors.inkSoft,
                style: FontStyle.italic,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 18,
              runSpacing: 8,
              children: [
                for (final r in items)
                  ReadingChip(r, style: KText.serif(size: 22, weight: weight)),
              ],
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (kanji.onyomi.isNotEmpty)
          group(tr.onyomi, tr.onDefinition, kanji.onyomi, FontWeight.w600),
        if (kanji.kunyomi.isNotEmpty)
          group(tr.kunyomi, tr.kunDefinition, kanji.kunyomi, FontWeight.w400),
      ],
    );
  }

  Widget _buildWords(BuildContext context) {
    if (kanji.words.isEmpty) return _empty(tr.noWords);
    return Column(
      children: kanji.words
          .map(
            (w) => Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: paperDecoration(shadowOffset: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Shrinks before it can push the buttons off a small
                  // phone with large text.
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.sizeOf(context).width * 0.28,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        w.word,
                        style: KText.serif(size: 26, weight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReadingChip(
                          w.reading,
                          meaning: w.meaning,
                          style: KText.serif(size: 15, color: KColors.inkSoft),
                        ),
                        const SizedBox(height: 4),
                        Text(w.meaning, style: KText.serif(size: 16)),
                      ],
                    ),
                  ),
                  SaveWordButton(
                    SavedWord(
                      word: w.word,
                      reading: w.reading,
                      meaning: w.meaning,
                      source: kanji.kanji,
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
    if (kanji.examples.isEmpty) return _empty(tr.noExamples);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: kanji.examples
          .map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 4,
                    height: e.reading.isEmpty ? 56 : 80,
                    margin: const EdgeInsets.only(right: 16, top: 2),
                    color: KColors.ink,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: SentenceText(
                                sentence: e.japanese,
                                furigana: e.furigana,
                                reading: e.reading,
                                target: kanji.kanji,
                              ),
                            ),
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
                            tr.tatoebaNumber('${e.tatoebaId}').toUpperCase(),
                            style: KText.mono(
                              color: KColors.inkFaint,
                              size: 10,
                              letterSpacing: 1.5,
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
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: paperDecoration(shadowOffset: 5),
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
        border: Border.all(color: KColors.ink, width: 2),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.brush_outlined, color: KColors.inkFaint, size: 30),
            const SizedBox(height: 8),
            Text(
              tr.noStrokeData,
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
