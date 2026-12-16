import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../../theme/motion.dart';
import '../study/widgets/stroke_order_view.dart';

Map<String, List<String>>? _all;

/// The strokes of the 92 basic kana, from KanjiVG, in the order they are
/// written.
Future<Map<String, List<String>>> loadKanaStrokes() async {
  return _all ??= {
    for (final e
        in (jsonDecode(await rootBundle.loadString('assets/kana/strokes.json'))
                as Map<String, dynamic>)
            .entries)
      e.key: List<String>.from(e.value as List),
  };
}

/// "Stroke order": a line that opens the animation of how [char] is written,
/// so it takes no room until asked for.
class KanaStrokes extends StatefulWidget {
  const KanaStrokes(this.char, {super.key});

  final String char;

  @override
  State<KanaStrokes> createState() => _KanaStrokesState();
}

class _KanaStrokesState extends State<KanaStrokes> {
  var _open = false;
  List<String>? _paths;

  @override
  void initState() {
    super.initState();
    loadKanaStrokes().then((all) {
      if (mounted) setState(() => _paths = all[widget.char]);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_paths == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          Semantics(
            button: true,
            expanded: _open,
            child: Pressable(
              onTap: () => setState(() => _open = !_open),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: paperDecoration(radius: 20, shadowOffset: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.draw_outlined, size: 16, color: KColors.ink),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        tr.kanaStrokes.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: KText.label(color: KColors.ink, size: 10.5),
                      ),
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
            child: _open
                ? Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: StrokeOrderView(
                      key: ValueKey(widget.char),
                      paths: _paths!,
                      size: 170,
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
