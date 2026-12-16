import 'package:flutter/material.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../study/widgets/speak_button.dart';
import '../study/widgets/ticket.dart';
import 'kana_texts.dart';
import 'kana_widgets.dart';

/// Short texts in kana only: read them, listen, and check the sounds and the
/// meaning when you want to.
class KanaReadPage extends StatefulWidget {
  const KanaReadPage({super.key});

  @override
  State<KanaReadPage> createState() => _KanaReadPageState();
}

class _KanaReadPageState extends State<KanaReadPage> {
  var _sound = false;
  var _meaning = false;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    appBar: AppBar(
      title: Text(
        tr.kanaReadTitle.toUpperCase(),
        style: KText.label(color: KColors.ink, size: 13),
      ),
      leading: KIconButton(
        icon: Icons.arrow_back,
        onPressed: () => Navigator.of(context).pop(),
      ),
    ),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 22, 48),
            children: [
              Text(
                tr.kanaReadBlurb,
                style: KText.serif(size: 15, height: 1.45),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: KanaButton(
                      tr.kanaReadSound.toUpperCase(),
                      filled: _sound,
                      onTap: () => setState(() => _sound = !_sound),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: KanaButton(
                      tr.kanaReadMeaning.toUpperCase(),
                      filled: _meaning,
                      onTap: () => setState(() => _meaning = !_meaning),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              for (final t in kanaTexts) _text(t),
            ],
          ),
        ),
      ),
    ),
  );

  Widget _text(KanaText t) => Container(
    margin: const EdgeInsets.only(bottom: 18),
    padding: const EdgeInsets.fromLTRB(16, 14, 12, 6),
    decoration: framed(width: 2, shadow: 2),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${t.katakana ? 'カタカナ' : 'ひらがな'}  ·  ${t.title}',
          style: KText.label(color: KColors.inkSoft, size: 11),
        ),
        const SizedBox(height: 8),
        for (final l in t.lines)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.japanese,
                        style: KText.serif(size: 20, height: 1.3),
                      ),
                      if (_sound)
                        Text(
                          l.romaji,
                          textDirection: TextDirection.ltr,
                          style: KText.mono(size: 12, color: KColors.inkSoft),
                        ),
                      if (_meaning)
                        Text(
                          l.meaning,
                          style: KText.serif(size: 14, style: FontStyle.italic),
                        ),
                    ],
                  ),
                ),
                SpeakButton(l.japanese),
              ],
            ),
          ),
      ],
    ),
  );
}
