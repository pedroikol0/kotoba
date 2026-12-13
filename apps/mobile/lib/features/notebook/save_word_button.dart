import 'package:flutter/material.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import 'notebook_repository.dart';

/// A bookmark that keeps [word] in the notebook, or takes it out.
class SaveWordButton extends StatefulWidget {
  const SaveWordButton(this.word, {super.key});

  final SavedWord word;

  @override
  State<SaveWordButton> createState() => _SaveWordButtonState();
}

class _SaveWordButtonState extends State<SaveWordButton> {
  @override
  Widget build(BuildContext context) {
    final repo = NotebookRepository();
    final w = widget.word;
    final saved = repo.contains(w.word, w.reading);
    return IconButton(
      tooltip: saved ? tr.savedRemove : tr.saveWord,
      visualDensity: VisualDensity.compact,
      icon: Icon(
        saved ? Icons.bookmark : Icons.bookmark_border,
        size: 22,
        color: KColors.ink,
      ),
      onPressed: () async {
        await (saved ? repo.remove(w.word, w.reading) : repo.save(w));
        if (mounted) setState(() {});
      },
    );
  }
}
