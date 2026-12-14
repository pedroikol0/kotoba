import 'package:flutter/material.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../study/repositories/kanji_index.dart';
import 'glossary.dart';
import 'notebook_repository.dart';
import 'word_sheet.dart';
import '../../theme/motion.dart';

/// The saved words. Words written with kanji from outside N5, the kanji of the
/// modules, are marked.
class NotebookPage extends StatefulWidget {
  const NotebookPage({super.key});

  @override
  State<NotebookPage> createState() => _NotebookPageState();
}

class _NotebookPageState extends State<NotebookPage> {
  final _repo = NotebookRepository();
  Set<String> _outside = const {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await Glossary.load();
    final index = await KanjiIndex.instance.load();
    if (!mounted) return;
    setState(() {
      _outside = {
        for (final k in index.values)
          if (k.jlpt != 'N5') k.kanji,
      };
    });
  }

  Future<void> _open(SavedWord w) async {
    await showWordSheet(context, w);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final words = _repo.words();
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: KColors.ink),
        centerTitle: true,
        title: Text(
          tr.notebook.toUpperCase(),
          style: KText.mono(
            size: 12,
            weight: FontWeight.w700,
            letterSpacing: 2.5,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: words.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        tr.notebookEmpty,
                        textAlign: TextAlign.center,
                        style: KText.serif(
                          size: 17,
                          color: KColors.inkSoft,
                          style: FontStyle.italic,
                          height: 1.5,
                        ),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 48),
                    itemCount: words.length,
                    itemBuilder: (_, i) => _tile(words[i]),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _tile(SavedWord w) {
    final outside = w.word.split('').any(_outside.contains);
    return Pressable(
      behavior: HitTestBehavior.opaque,
      onTap: () => _open(w),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.fromLTRB(18, 14, 8, 14),
        decoration: paperDecoration(shadowOffset: 3, radius: 0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.end,
                    children: [
                      Text(
                        w.word,
                        style: KText.serif(size: 26, weight: FontWeight.w700),
                      ),
                      Text(
                        w.reading == w.word
                            ? wordRomaji(w.word, w.reading)
                            : w.reading,
                        style: KText.serif(size: 15, color: KColors.inkSoft),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(w.localMeaning, style: KText.serif(size: 16)),
                  if (w.source.isNotEmpty || outside) ...[
                    const SizedBox(height: 6),
                    Text(
                      [
                        if (outside) tr.newKanji,
                        if (w.source.isNotEmpty) w.source,
                      ].join('  ·  ').toUpperCase(),
                      style: KText.label(size: 10, color: KColors.inkSoft),
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              tooltip: tr.removeWord,
              icon: Icon(Icons.close, color: KColors.inkSoft, size: 20),
              onPressed: () async {
                await _repo.remove(w.word, w.reading);
                if (mounted) setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
