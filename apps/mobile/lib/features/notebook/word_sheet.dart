import 'package:flutter/material.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../study/widgets/speak_button.dart';
import 'notebook_repository.dart';
import '../../theme/motion.dart';

/// Romaji of a word, reading the particles the way they are said.
String wordRomaji(String word, String reading) => switch (word) {
  'は' => 'wa',
  'へ' => 'e',
  _ => toRomaji(reading),
};

/// The reading and meaning of a word, with a button to keep it.
Future<void> showWordSheet(BuildContext context, SavedWord word) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: KColors.card,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: KColors.ink, width: 3),
      ),
      constraints: const BoxConstraints(maxWidth: 560),
      builder: (_) => _WordSheet(word),
    );

class _WordSheet extends StatefulWidget {
  const _WordSheet(this.word);

  final SavedWord word;

  @override
  State<_WordSheet> createState() => _WordSheetState();
}

class _WordSheetState extends State<_WordSheet> {
  final _repo = NotebookRepository();

  Future<void> _toggle(bool saved) async {
    final w = widget.word;
    await (saved ? _repo.remove(w.word, w.reading) : _repo.save(w));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.word;
    final saved = _repo.contains(w.word, w.reading);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    w.word,
                    style: KText.serif(size: 38, weight: FontWeight.w700),
                  ),
                ),
                SpeakButton(w.reading),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              [
                if (w.reading != w.word) w.reading,
                wordRomaji(w.word, w.reading),
              ].join('  ·  '),
              style: KText.serif(size: 17, color: KColors.inkSoft),
            ),
            const SizedBox(height: 14),
            Text(w.localMeaning, style: KText.serif(size: 21, height: 1.4)),
            const SizedBox(height: 22),
            Pressable(
              onTap: () => _toggle(saved),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: saved ? KColors.card : KColors.ink,
                  border: Border.all(color: KColors.ink, width: 3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      saved ? Icons.bookmark : Icons.bookmark_border,
                      size: 20,
                      color: saved ? KColors.ink : KColors.card,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        (saved ? tr.savedRemove : tr.saveWord).toUpperCase(),
                        textAlign: TextAlign.center,
                        style: KText.mono(
                          size: 12,
                          weight: FontWeight.w700,
                          letterSpacing: 2,
                          color: saved ? KColors.ink : KColors.card,
                        ),
                      ),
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
}
