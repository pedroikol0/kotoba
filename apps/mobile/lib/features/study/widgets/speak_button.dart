import 'package:flutter/material.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../speech.dart';

/// Small speaker icon that reads [text] aloud in Japanese.
class SpeakButton extends StatelessWidget {
  final String text;
  final double size;
  const SpeakButton(this.text, {super.key, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tr.listen,
      padding: EdgeInsets.zero,
      constraints: BoxConstraints(minWidth: size + 12, minHeight: size + 12),
      icon: Icon(
        Icons.volume_up_outlined,
        size: size,
        color: KColors.vermilion,
      ),
      onPressed: () async {
        final messenger = ScaffoldMessenger.maybeOf(context);
        if (!await Speech.instance.speak(text)) {
          messenger
            ?..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(tr.noJapaneseVoices)));
        }
      },
    );
  }
}
