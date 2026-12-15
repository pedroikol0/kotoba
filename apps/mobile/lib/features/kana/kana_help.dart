import 'package:flutter/material.dart';

import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../../theme/motion.dart';
import '../study/widgets/ticket.dart';

/// "Hiragana or katakana?": one line that opens into the difference, so it
/// takes no room until asked for.
class KanaHelp extends StatefulWidget {
  const KanaHelp({super.key});

  @override
  State<KanaHelp> createState() => _KanaHelpState();
}

class _KanaHelpState extends State<KanaHelp> {
  var _open = false;

  @override
  Widget build(BuildContext context) => Container(
    decoration: framed(width: 2, shadow: 2),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          expanded: _open,
          child: Pressable(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      tr.kanaHelpTitle,
                      style: KText.serif(size: 16, weight: FontWeight.w700),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _open ? 0.5 : 0,
                    duration: const Duration(milliseconds: 220),
                    child: Icon(Icons.expand_more, color: KColors.ink),
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: stillness(context)
              ? Duration.zero
              : const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: _open ? _body() : const SizedBox(width: double.infinity),
        ),
      ],
    ),
  );

  Widget _body() => Padding(
    padding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _text(tr.kanaHelpSame),
        _script('ひらがな', 'Hiragana', tr.kanaHelpHira, 'ねこ', 'neko'),
        _script('カタカナ', 'Katakana', tr.kanaHelpKata, 'コーヒー', 'kōhī'),
        const SizedBox(height: 14),
        _text(tr.kanaHelpStart),
      ],
    ),
  );

  Widget _text(String text) =>
      Text(text, style: KText.serif(size: 14, height: 1.45));

  Widget _script(
    String japanese,
    String name,
    String about,
    String word,
    String romaji,
  ) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.only(top: 10),
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: KColors.ink, width: 1)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$japanese  ·  $name',
          style: KText.serif(size: 18, weight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        _text(about),
        const SizedBox(height: 4),
        Text(
          '$word  ($romaji)',
          style: KText.mono(size: 13, color: KColors.inkSoft),
        ),
      ],
    ),
  );
}
