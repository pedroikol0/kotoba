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

/// Opens the guide, at [topic] when the screen it was called from has one.
Future<void> openGuide(BuildContext context, {String? topic}) {
  AppSettings.instance.setGuideSeen();
  return Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => GuidePage(topic: topic)));
}

String _sectionName(String section) => switch (section) {
  'start' => tr.guideStart,
  'history' => tr.guideHistory,
  'sounds' => tr.guideSounds,
  'writing' => tr.guideWriting,
  'foreign' => tr.guideForeign,
  'curiosities' => tr.guideCuriosities,
  'grammar' => tr.guideGrammar,
  _ => tr.guideAdvanced,
};

/// The (!) of an app bar: the guide, at the topic that fits the screen.
class GuideButton extends StatelessWidget {
  const GuideButton({super.key, this.topic});

  final String? topic;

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
            onTap: () => openGuide(context, topic: topic),
            child: Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: framed(width: 3, shadow: 2),
              child: Icon(Icons.priority_high, size: 20, color: KColors.ink),
            ),
          ),
        ),
      ),
    ),
  );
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

/// Basic Japanese in short notes that open one at a time, by section.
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

  Widget _topic(GuideTopic t) {
    final open = _open == t.id;
    return Padding(
      key: open ? _opened : null,
      padding: const EdgeInsets.only(bottom: 14),
      child: Container(
        decoration: framed(width: 3, shadow: open ? 6 : 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              button: true,
              expanded: open,
              child: Pressable(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  setState(() => _open = open ? null : t.id);
                  if (!open) _show();
                },
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 62,
                      height: 62,
                      alignment: Alignment.center,
                      color: open ? KColors.ink : KColors.card,
                      padding: const EdgeInsets.all(8),
                      child: ExcludeSemantics(
                        // Two characters shrink to fit the square.
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            t.glyph,
                            textScaler: TextScaler.noScaling,
                            style: KText.serif(
                              size: 26,
                              color: open ? KColors.card : KColors.ink,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          t.title,
                          style: KText.serif(
                            size: 17,
                            weight: FontWeight.w700,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: open ? 0.5 : 0,
                      duration: const Duration(milliseconds: 220),
                      child: Icon(Icons.expand_more, color: KColors.ink),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: stillness(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: open ? _note(t) : const SizedBox(width: double.infinity),
            ),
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
        Text(t.body, style: KText.serif(size: 16, height: 1.5)),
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
