import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../../theme/motion.dart';
import '../guide/guide_page.dart';
import '../study/speech.dart';
import '../study/widgets/card_parts.dart';
import '../study/widgets/speak_button.dart';
import '../study/widgets/ticket.dart';
import 'kana_extras.dart';
import 'kana_practice.dart';
import 'kana_progress.dart';
import 'kana_stories.dart';
import 'kana_widgets.dart';
import 'kana_words.dart';

/// All the lessons on one page that scrolls. A line opens where it stands:
/// its kana with their stories, then practice, as many rounds as needed.
/// A lesson is listed by its sounds only until it is opened.
class KanaLearnPage extends StatefulWidget {
  const KanaLearnPage({super.key});

  @override
  State<KanaLearnPage> createState() => _KanaLearnPageState();
}

class _KanaLearnPageState extends State<KanaLearnPage> {
  var _script = KanaScript.hiragana;

  /// The line that is open; the first one not known yet when null, chosen
  /// once so that the line being practised stays put as it becomes known.
  int? _open;
  final _keys = <int, GlobalKey>{};
  final _details = <String>{};

  GlobalKey _key(int i) => _keys.putIfAbsent(i, GlobalKey.new);

  int _firstUnfinished(List<KanaRow> rows, KanaProgress p) {
    for (var i = 0; i < rows.length; i++) {
      if (p.knownAmong(rows[i].gana) < rows[i].gana.length) return i;
    }
    return 0;
  }

  void _toggle(int i) {
    setState(() {
      _open = _open == i ? -1 : i;
    });
    if (_open == i) _reveal(i);
  }

  void _reveal(int i) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final c = _key(i).currentContext;
      if (c == null || !c.mounted) return;
      await Scrollable.ensureVisible(
        c,
        duration: stillness(c)
            ? Duration.zero
            : const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final rows = kanaRows(_script, marked: true);
    _open ??= _firstUnfinished(rows, KanaProgress());
    final topic = _open! >= 0 && _open! < rows.length
        ? rows[_open!].gana
              .map((g) => hintTopicFor(g.char))
              .firstWhere((t) => t != null, orElse: () => null)
        : null;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          tr.kanaLearn.toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.of(context).pop(),
        ),
        // The (!) of the open line: it pulses when the guide has a note on
        // something in it. Without one it explains the method.
        actions: [
          GuideButton(
            key: ValueKey('help-$topic-$_script'),
            topic:
                topic ??
                (_script == KanaScript.katakana ? 'gairaigo' : 'kanamethod'),
            hint: topic != null,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ValueListenableBuilder<Box>(
              valueListenable: Hive.box(
                'srs_meta',
              ).listenable(keys: [KanaProgress.masteryKey]),
              builder: (context, box, _) {
                final progress = KanaProgress(box);
                final total = rows.fold<int>(0, (n, r) => n + r.gana.length);
                final known = rows.fold<int>(
                  0,
                  (n, r) => n + progress.knownAmong(r.gana),
                );
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 22, 48),
                  children: [
                    KanaScriptTabs(
                      value: _script,
                      onChanged: (s) => setState(() {
                        _script = s;
                        _open = null;
                        _keys.clear();
                      }),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      tr.kanaLessonIntro,
                      style: KText.serif(size: 15, height: 1.45),
                    ),
                    const SizedBox(height: 14),
                    _overall(known, total),
                    const SizedBox(height: 12),
                    Text(
                      tr.kanaLearnHint,
                      textAlign: TextAlign.center,
                      style: KText.serif(
                        size: 14,
                        color: KColors.inkSoft,
                        style: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 18),
                    for (var i = 0; i < rows.length; i++)
                      _lesson(rows, i, progress),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _overall(int known, int total) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        tr.kanaKnownOf(known, total).toUpperCase(),
        textDirection: Directionality.of(context),
        style: KText.label(size: 10),
      ),
      const SizedBox(height: 8),
      Container(
        height: 12,
        alignment: AlignmentDirectional.centerStart,
        decoration: framed(width: 2.5, shadow: 3),
        child: FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: total == 0 ? 0 : known / total,
          heightFactor: 1,
          child: ColoredBox(color: KColors.ink),
        ),
      ),
    ],
  );

  Widget _lesson(List<KanaRow> rows, int i, KanaProgress progress) {
    final line = rows[i];
    final kana = line.gana;
    final known = progress.knownAmong(kana);
    final done = known == kana.length;
    final open = _open == i;
    final sounds = kana.map((g) => g.romaji).join('  ');
    final fg = done ? KColors.card : KColors.ink;
    return Padding(
      key: _key(i),
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: open,
            label: '$sounds, $known/${kana.length}',
            excludeSemantics: true,
            child: Pressable(
              onTap: () => _toggle(i),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: framed(filled: done),
                // Sounds read left to right in every language.
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    SizedBox(
                      width: 34,
                      child: Text(
                        '${i + 1}',
                        textDirection: TextDirection.ltr,
                        style: KText.mono(size: 12, color: fg),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        sounds,
                        textDirection: TextDirection.ltr,
                        style: KText.mono(
                          size: 15,
                          weight: FontWeight.w700,
                          color: fg,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '$known/${kana.length}',
                      textDirection: TextDirection.ltr,
                      style: KText.mono(size: 11, color: fg),
                    ),
                    const SizedBox(width: 10),
                    Icon(
                      open ? Icons.expand_less : Icons.expand_more,
                      color: fg,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: open
                ? _body(rows, i, progress)
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  /// The line's own kana, then practice.
  Widget _body(List<KanaRow> rows, int i, KanaProgress progress) {
    final line = rows[i];
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final g in line.gana) _kanaCard(g, progress),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: framed(width: 2.5, shadow: 4),
            child: KanaPractice(
              key: ValueKey('practice-$_script-$i'),
              line: line,
              mix: _mix(rows, i, progress),
              onNext: i + 1 < rows.length
                  ? () {
                      setState(() {
                        _open = i + 1;
                      });
                      _reveal(i + 1);
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  /// Up to three kana of earlier lines that are started but not firm yet.
  List<Gana> _mix(List<KanaRow> rows, int i, KanaProgress progress) {
    final weak = <Gana>[
      for (var j = 0; j < i; j++)
        for (final g in rows[j].gana)
          if (progress.streak(g.char) > 0 &&
              progress.streak(g.char) < KanaProgress.mastered)
            g,
    ]..sort((a, b) => progress.streak(a.char) - progress.streak(b.char));
    return weak.take(3).toList();
  }

  Widget _kanaCard(Gana g, KanaProgress progress) {
    final streak = progress.streak(g.char);
    final known = streak >= KanaProgress.mastered;
    final story = storyOf(g.char);
    final word = isKatakana(g.char) ? null : wordFor(toHiragana(g.char));
    final more = _details.contains(g.char);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        decoration: framed(width: 2.5, shadow: 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              button: true,
              label: '${g.char} ${g.romaji}',
              excludeSemantics: true,
              child: Pressable(
                behavior: HitTestBehavior.opaque,
                onTap: () => Speech.instance.speak(g.char),
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    BoldGlyph(g.char, 64),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            g.romaji,
                            textDirection: TextDirection.ltr,
                            style: KText.mono(
                              size: 26,
                              weight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (var d = 0; d < KanaProgress.mastered; d++)
                                Container(
                                  width: 9,
                                  height: 9,
                                  margin: const EdgeInsets.only(right: 4),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: d < streak
                                        ? KColors.ink
                                        : Colors.transparent,
                                    border: Border.all(
                                      color: KColors.ink,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              if (known) ...[
                                const SizedBox(width: 4),
                                Icon(Icons.check, size: 14, color: KColors.ink),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.volume_up, color: KColors.ink),
                  ],
                ),
              ),
            ),
            if (story != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(story, style: KText.serif(size: 14, height: 1.4)),
              ),
            if (word != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${word.japanese} · ${word.romaji} · ${word.meaning}',
                        style: KText.serif(
                          size: 14,
                          color: KColors.inkSoft,
                          style: FontStyle.italic,
                        ),
                      ),
                    ),
                    SpeakButton(word.japanese),
                  ],
                ),
              ),
            Pressable(
              onTap: () => setState(
                () => more ? _details.remove(g.char) : _details.add(g.char),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      (more ? tr.kanaLess : tr.kanaMore).toUpperCase(),
                      style: KText.label(size: 10),
                    ),
                    Icon(
                      more ? Icons.expand_less : Icons.expand_more,
                      size: 18,
                      color: KColors.ink,
                    ),
                  ],
                ),
              ),
            ),
            if (more) ...kanaExtras(g, story: false, word: false),
          ],
        ),
      ),
    );
  }
}
