import 'dart:math' as math;
import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';

import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../../theme/motion.dart';
import '../settings/app_settings.dart';
import '../study/widgets/speak_button.dart';
import '../study/widgets/ticket.dart';
import 'guide.dart';
import 'guide_art.dart';

/// Opens the guide, at [topic] when the screen it was called from has one.
Future<void> openGuide(BuildContext context, {String? topic}) {
  AppSettings.instance.setGuideSeen();
  return Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => GuidePage(topic: topic)));
}

String _sectionName(String section) => switch (section) {
  'start' => tr.guideStart,
  'study' => tr.guideStudy,
  'history' => tr.guideHistory,
  'sounds' => tr.guideSounds,
  'writing' => tr.guideWriting,
  'foreign' => tr.guideForeign,
  'curiosities' => tr.guideCuriosities,
  'grammar' => tr.guideGrammar,
  _ => tr.guideAdvanced,
};

/// The (!) of an app bar: the guide, at the topic that fits the screen.
///
/// With [hint] it pulses twice, like a heartbeat, the first time the screen
/// has something the note explains; opening it puts the pulse to rest for
/// good.
class GuideButton extends StatefulWidget {
  const GuideButton({super.key, this.topic, this.hint = false});

  final String? topic;
  final bool hint;

  @override
  State<GuideButton> createState() => _GuideButtonState();
}

class _GuideButtonState extends State<GuideButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _beat = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );

  bool get _pulsing =>
      widget.hint &&
      widget.topic != null &&
      !AppSettings.instance.hintSeen(widget.topic!);

  @override
  void initState() {
    super.initState();
    AppSettings.instance.addListener(_changed);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _start();
  }

  @override
  void didUpdateWidget(GuideButton old) {
    super.didUpdateWidget(old);
    if (old.topic != widget.topic || old.hint != widget.hint) _start();
  }

  void _changed() {
    if (mounted) setState(_start);
  }

  /// A few beats, then the dot alone: enough to be noticed, never a loop.
  void _start() {
    if (_pulsing && !stillness(context)) {
      if (!_beat.isAnimating) _beat.repeat(count: 4);
    } else {
      _beat.stop();
    }
  }

  @override
  void dispose() {
    AppSettings.instance.removeListener(_changed);
    _beat.dispose();
    super.dispose();
  }

  void _open() {
    final topic = widget.topic;
    if (topic != null) AppSettings.instance.setHintSeen(topic);
    openGuide(context, topic: topic);
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 10),
    child: Center(
      child: Tooltip(
        message: tr.guideTitle,
        child: Semantics(
          button: true,
          label: tr.guideTitle,
          child: Pressable(
            behavior: HitTestBehavior.opaque,
            onTap: _open,
            child: SizedBox(
              width: 36,
              height: 36,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  if (_pulsing)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: AnimatedBuilder(
                          animation: _beat,
                          builder: (_, _) => CustomPaint(
                            painter: _BeatPainter(_beat.value, KColors.ink),
                          ),
                        ),
                      ),
                    ),
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: framed(width: 3, shadow: 2),
                    child: Icon(
                      Icons.priority_high,
                      size: 20,
                      color: KColors.ink,
                    ),
                  ),
                  if (_pulsing)
                    PositionedDirectional(
                      top: -3,
                      end: -3,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: KColors.ink,
                          shape: BoxShape.circle,
                          border: Border.all(color: KColors.card, width: 1.5),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Two black rings spreading from the button, one after the other: tum-tum.
class _BeatPainter extends CustomPainter {
  _BeatPainter(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    for (final start in const [0.0, 0.2]) {
      final p = ((t - start) / 0.3).clamp(0.0, 1.0);
      if (p <= 0 || p >= 1) continue;
      canvas.drawCircle(
        c,
        18 + 22 * Curves.easeOut.transform(p),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = color.withValues(alpha: 1 - p),
      );
    }
  }

  @override
  bool shouldRepaint(_BeatPainter old) => old.t != t || old.color != color;
}

/// Pulses a few times to say "there is something here", until [on] is false.
class Beckon extends StatelessWidget {
  const Beckon({super.key, required this.on, required this.child});

  final bool on;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!on || stillness(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 4),
      duration: const Duration(milliseconds: 4400),
      builder: (context, t, child) => Transform.scale(
        // A quick swell at the start of each second, then rest.
        scale: 1 + 0.16 * math.sin(math.pi * ((t % 1) * 2.5).clamp(0, 1)),
        child: child,
      ),
      child: child,
    );
  }
}

/// Basic Japanese in short notes, by section. Everything is open: the
/// sections are the only thing to tap.
class GuidePage extends StatefulWidget {
  const GuidePage({super.key, this.topic});

  final String? topic;

  @override
  State<GuidePage> createState() => _GuidePageState();
}

class _GuidePageState extends State<GuidePage> {
  late final _guide = loadGuide();
  String? _section;
  String? _open;
  final _opened = GlobalKey();
  final _tab = GlobalKey();

  @override
  void initState() {
    super.initState();
    _open = widget.topic;
    _guide.then((topics) {
      if (!mounted) return;
      setState(() {
        _section = topics
            .where((t) => t.id == widget.topic)
            .map((t) => t.section)
            .firstOrNull;
      });
      if (widget.topic != null) {
        _showTab();
        _show();
      }
    }).ignore();
  }

  /// Slides the row of sections to the chosen one.
  void _showTab() => WidgetsBinding.instance.addPostFrameCallback((_) {
    final at = _tab.currentContext;
    if (at == null || !at.mounted) return;
    Scrollable.ensureVisible(
      at,
      alignment: 0.5,
      duration: stillness(at)
          ? Duration.zero
          : const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  });

  /// Brings the open note into view, once it has been laid out.
  void _show() => WidgetsBinding.instance.addPostFrameCallback((_) {
    final at = _opened.currentContext;
    if (at == null || !at.mounted) return;
    Scrollable.ensureVisible(
      at,
      alignment: 0.05,
      duration: stillness(at)
          ? Duration.zero
          : const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
    );
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          tr.guideTitle.toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Align(
          // A short section stays under the tabs, at the top.
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: FutureBuilder<List<GuideTopic>>(
              future: _guide,
              builder: (context, snap) {
                final topics = snap.data;
                if (topics == null) return const SizedBox();
                final section = _section ?? guideSections.first;
                final shown = [
                  for (final t in topics)
                    if (t.section == section) t,
                ];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _tabs(context, section),
                    Expanded(
                      child: SingleChildScrollView(
                        // Each section starts from its first note.
                        key: ValueKey(section),
                        padding: const EdgeInsets.fromLTRB(20, 18, 22, 48),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final (i, t) in shown.indexed)
                              Reveal(
                                // A new section arrives again, one by one.
                                key: ValueKey('${t.section}-${t.id}'),
                                order: i,
                                child: _topic(t),
                              ),
                            ?_next(section),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _go(String section) {
    setState(() {
      _section = section;
      _open = null;
    });
    _showTab();
  }

  /// The way on at the foot of a section, to read the guide straight through.
  Widget? _next(String section) {
    final at = guideSections.indexOf(section) + 1;
    if (at == guideSections.length) return null;
    final next = guideSections[at];
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Semantics(
        button: true,
        child: Pressable(
          onTap: () => _go(next),
          child: StubButton(tr.guideNext(_sectionName(next))),
        ),
      ),
    );
  }

  /// One row, however many sections there are: it slides sideways.
  Widget _tabs(BuildContext context, String section) => Container(
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: KColors.ink, width: 3)),
    ),
    child: ScrollConfiguration(
      // Also dragged with a mouse, on the web.
      behavior: ScrollConfiguration.of(
        context,
      ).copyWith(dragDevices: PointerDeviceKind.values.toSet()),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 8, 22, 14),
        child: Row(
          children: [
            for (final s in guideSections)
              Padding(
                key: s == section ? _tab : null,
                padding: const EdgeInsetsDirectional.only(end: 10),
                child: _tabButton(s, s == section),
              ),
          ],
        ),
      ),
    ),
  );

  Widget _tabButton(String s, bool on) => Semantics(
    button: true,
    selected: on,
    child: Pressable(
      onTap: () => _go(s),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: framed(filled: on, width: 2, shadow: 2),
        child: Text(
          _sectionName(s).toUpperCase(),
          style: KText.mono(
            size: 11,
            weight: FontWeight.w700,
            letterSpacing: 2,
            color: on ? KColors.card : KColors.ink,
          ),
        ),
      ),
    ),
  );

  /// A note, open and ready to read: a title, the text, a drawing when it has
  /// one and the examples. Nothing to tap to see it.
  Widget _topic(GuideTopic t) {
    // The note a screen sent the reader to is set apart.
    final chosen = _open == t.id;
    return Padding(
      key: chosen ? _opened : null,
      padding: const EdgeInsets.only(bottom: 22),
      child: Container(
        decoration: framed(width: 3, shadow: chosen ? 6 : 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 62,
                  height: 62,
                  alignment: Alignment.center,
                  color: KColors.ink,
                  padding: const EdgeInsets.all(8),
                  child: ExcludeSemantics(
                    // Two characters shrink to fit the square.
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        t.glyph,
                        textScaler: TextScaler.noScaling,
                        style: KText.serif(size: 26, color: KColors.card),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 4,
                    ),
                    child: Semantics(
                      header: true,
                      child: Text(
                        t.title,
                        style: KText.serif(
                          size: 18,
                          weight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            _note(t),
          ],
        ),
      ),
    );
  }

  Widget _note(GuideTopic t) => Container(
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: KColors.ink, width: 3)),
    ),
    padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(highlighted(t.body, KText.serif(size: 16, height: 1.5))),
        if (t.art != null) GuideArt(t.art!),
        for (final e in t.examples) _example(e),
      ],
    ),
  );

  Widget _example(GuideExample e) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.only(top: 10),
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: KColors.line, width: 1.5)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(e.japanese, style: KText.serif(size: 21, height: 1.3)),
              Text(
                e.romaji,
                style: KText.mono(size: 12, color: KColors.inkSoft),
              ),
              const SizedBox(height: 2),
              Text(
                e.meaning,
                style: KText.serif(
                  size: 14,
                  style: FontStyle.italic,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        SpeakButton(e.japanese),
      ],
    ),
  );
}

/// [text] with the parts written as `[[like this]]` set apart as a small
/// label, so a sound or a mark stands out in the running text.
@visibleForTesting
TextSpan highlighted(String text, TextStyle base) {
  final marked = RegExp(r'\[\[(.+?)\]\]');
  final spans = <InlineSpan>[];
  var at = 0;
  for (final m in marked.allMatches(text)) {
    if (m.start > at) spans.add(TextSpan(text: text.substring(at, m.start)));
    spans.add(
      TextSpan(
        // Thin spaces keep the label from touching its neighbours.
        text: '\u2009${m[1]}\u2009',
        style: KText.mono(
          size: (base.fontSize ?? 16) - 1,
          weight: FontWeight.w700,
          color: KColors.card,
        ).copyWith(backgroundColor: KColors.ink),
      ),
    );
    at = m.end;
  }
  if (at < text.length) spans.add(TextSpan(text: text.substring(at)));
  return TextSpan(style: base, children: spans);
}
