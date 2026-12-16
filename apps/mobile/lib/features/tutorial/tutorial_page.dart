import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../brand/dots.dart';
import '../../brand/kippu_mark.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../../theme/motion.dart';
import '../settings/app_settings.dart';
import '../study/controllers/study_controller.dart' show earlyReviews;
import '../study/repositories/srs_repository.dart';
import '../study/widgets/ticket.dart';

/// Shows the tutorial over [child] the first time the app is opened: no
/// tutorial seen and nothing studied yet.
class FirstRun extends StatefulWidget {
  const FirstRun({super.key, required this.child});

  final Widget child;

  @override
  State<FirstRun> createState() => _FirstRunState();
}

class _FirstRunState extends State<FirstRun> {
  @override
  void initState() {
    super.initState();
    if (AppSettings.instance.tutorialSeen ||
        SrsRepository().cardsBox.isNotEmpty) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) openTutorial(context);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

Future<void> openTutorial(BuildContext context) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => const TutorialPage(),
  ),
);

/// The welcome, one question about the reader, then how the app works: sheets
/// grouped in chapters.
class TutorialPage extends StatefulWidget {
  const TutorialPage({super.key});

  @override
  State<TutorialPage> createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  final _pages = PageController();
  int _at = 0;
  static const _count = 7;

  /// The sheet with the question about kana. Going on without answering is
  /// the same as saying "I am new to this": the gentler start. A button that
  /// does nothing looked like a broken app.
  static const _question = 2;
  late String _kana = AppSettings.instance.kanaLevel;

  Future<void> _answer(String level) async {
    setState(() => _kana = level);
    AppSettings.instance.setKanaLevel(level);
    // Long enough to see the choice taken.
    await Future<void>.delayed(const Duration(milliseconds: 320));
    if (mounted && _at == _question) _next();
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  /// Leaves at once: what is saved does not hold the button back. Written
  /// first and awaited, a database that answers late kept the tutorial open.
  void _close() {
    AppSettings.instance.setTutorialSeen();
    Navigator.of(context).maybePop();
  }

  void _next() {
    if (_at == _question && _kana.isEmpty) {
      _kana = 'new';
      AppSettings.instance.setKanaLevel('new');
    }
    if (_at == _count - 1) {
      _close();
    } else if (stillness(context)) {
      _pages.jumpToPage(_at + 1);
    } else {
      _pages.nextPage(
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = AppSettings.instance;
    final fresh = settings.newPerDay;
    final reviews = settings.maxReviews == 0 ? 20 : settings.maxReviews;
    final sheets = [
      _sheet(const _Welcome(), tr.tutWelcomeTitle, [tr.tutWelcomeBody]),
      _route(),
      _ask(),
      _sheet(const _ThrownCard(), tr.tutCardTitle, [
        tr.tutCardFlip,
        tr.tutCardThrow,
        tr.tutCardMore,
      ]),
      _sheet(const _Ladder(), tr.tutRepeatTitle, [
        tr.tutRepeatBody,
        tr.tutRepeatMiss,
      ]),
      _sheet(_Daily(fresh: fresh, reviews: reviews), tr.tutUseTitle, [
        tr.tutUseDaily,
        tr.tutUseHonest,
        tr.tutUseForgiven,
      ]),
      _sheet(const _Departure(), tr.tutMoreTitle, [
        tr.tutMoreModules,
        tr.tutMoreKana,
        tr.tutMoreSettings,
        tr.tutMoreGuide,
      ]),
    ];
    final chapter = switch (_at) {
      0 || 1 => (1, tr.introChapterWelcome),
      _question => (2, tr.introChapterYou),
      _ when _at < _count - 1 => (3, tr.introChapterHow),
      _ => (4, tr.introChapterGo),
    };

    return Scaffold(
      backgroundColor: KColors.paper,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 24, end: 8),
                  child: Row(
                    children: [
                      Expanded(child: _chapter(chapter.$1, chapter.$2)),
                      TextButton(
                        onPressed: _close,
                        child: Text(
                          tr.tutSkip.toUpperCase(),
                          style: KText.mono(size: 11, letterSpacing: 2),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _pages,
                    onPageChanged: (i) {
                      // Swiping past the question is also an answer.
                      if (_at == _question && _kana.isEmpty && i > _question) {
                        _kana = 'new';
                        AppSettings.instance.setKanaLevel('new');
                      }
                      setState(() => _at = i);
                    },
                    children: sheets,
                  ),
                ),
                const SizedBox(height: 10),
                ExcludeSemantics(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < _count; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == _at ? 28 : 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: i == _at ? KColors.ink : KColors.card,
                            border: Border.all(color: KColors.ink, width: 2),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 27, 18),
                  child: Semantics(
                    button: true,
                    child: Pressable(
                      onTap: _next,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 17),
                        alignment: Alignment.center,
                        decoration: framed(filled: true),
                        child: Text(
                          (_at == _count - 1 ? tr.tutStart : tr.tutNext)
                              .toUpperCase(),
                          style: KText.mono(
                            size: 13,
                            weight: FontWeight.w700,
                            letterSpacing: 3,
                            color: KColors.card,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Which of the four parts of the introduction this is.
  Widget _chapter(int no, String name) => AnimatedSwitcher(
    duration: stillness(context)
        ? Duration.zero
        : const Duration(milliseconds: 240),
    layoutBuilder: (current, previous) => Stack(
      alignment: AlignmentDirectional.centerStart,
      children: [...previous, ?current],
    ),
    child: Row(
      key: ValueKey(no),
      children: [
        ExcludeSemantics(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            color: KColors.ink,
            child: Text(
              '$no/4',
              style: KText.mono(
                size: 11,
                weight: FontWeight.w700,
                color: KColors.card,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            name.toUpperCase(),
            style: KText.mono(
              size: 11,
              weight: FontWeight.w700,
              letterSpacing: 2,
              color: KColors.ink,
            ),
          ),
        ),
      ],
    ),
  );

  /// The road ahead, as the stops of a train line.
  Widget _route() {
    final stops = [
      ('あ', tr.introStopSounds, tr.introStopSoundsHint),
      ('漢', tr.introStopKanji, tr.introStopKanjiHint),
      ('!', tr.introStopLanguage, tr.introStopLanguageHint),
    ];
    return _middle(
      padding: const EdgeInsets.fromLTRB(24, 12, 27, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            tr.introRouteTitle,
            style: KText.serif(size: 28, weight: FontWeight.w700, height: 1.15),
          ),
          const SizedBox(height: 10),
          Text(tr.introRouteBody, style: KText.serif(size: 16, height: 1.45)),
          const SizedBox(height: 26),
          for (final (i, stop) in stops.indexed)
            Reveal(
              order: 2 + i * 3,
              child: _stop(stop, first: i == 0, last: i == stops.length - 1),
            ),
        ],
      ),
    );
  }

  Widget _stop(
    (String, String, String) stop, {
    required bool first,
    required bool last,
  }) {
    final (glyph, title, hint) = stop;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 52,
            child: Column(
              children: [
                ExcludeSemantics(
                  child: Container(
                    width: 52,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: framed(filled: first, width: 3, shadow: 0),
                    child: Text(
                      glyph,
                      textScaler: TextScaler.noScaling,
                      style: KText.serif(
                        size: 26,
                        color: first ? KColors.card : KColors.ink,
                      ),
                    ),
                  ),
                ),
                // The track on to the next stop.
                if (!last)
                  Expanded(child: Container(width: 4, color: KColors.ink)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 2, bottom: last ? 0 : 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: KText.serif(
                      size: 20,
                      weight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(hint, style: KText.serif(size: 14, height: 1.4)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ask() => _middle(
    padding: const EdgeInsets.fromLTRB(24, 12, 27, 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          tr.askKanaTitle,
          style: KText.serif(size: 28, weight: FontWeight.w700, height: 1.15),
        ),
        const SizedBox(height: 10),
        Text(tr.askKanaBody, style: KText.serif(size: 16, height: 1.45)),
        const SizedBox(height: 26),
        Reveal(
          order: 1,
          child: _choice('new', 'あ?', tr.askKanaNo, tr.askKanaNoHint),
        ),
        const SizedBox(height: 18),
        Reveal(
          order: 3,
          child: _choice('reads', 'あア', tr.askKanaYes, tr.askKanaYesHint),
        ),
      ],
    ),
  );

  Widget _choice(String level, String glyph, String title, String hint) {
    final on = _kana == level;
    final fg = on ? KColors.card : KColors.ink;
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        behavior: HitTestBehavior.opaque,
        onTap: () => _answer(level),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.all(16),
          decoration: framed(filled: on, width: 4, shadow: on ? 2 : 6),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Text(
                  glyph,
                  textScaler: TextScaler.noScaling,
                  style: KText.serif(size: 36, color: fg),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: KText.serif(
                        size: 19,
                        weight: FontWeight.w700,
                        color: fg,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hint,
                      style: KText.serif(size: 13, color: fg, height: 1.35),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _middle({required EdgeInsets padding, required Widget child}) =>
      Center(
        child: SingleChildScrollView(padding: padding, child: child),
      );

  Widget _sheet(Widget art, String title, List<String> lines) => _middle(
    padding: const EdgeInsets.fromLTRB(24, 4, 27, 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: SizedBox(
            height: 230,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(width: 340, height: 230, child: art),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          title,
          style: KText.serif(size: 28, weight: FontWeight.w700, height: 1.15),
        ),
        for (final line in lines) ...[
          const SizedBox(height: 14),
          Text(line, style: KText.serif(size: 16, height: 1.45)),
        ],
      ],
    ),
  );
}

/// Art is a picture: its few words stay at their drawn size.
Widget _fixed(BuildContext context, Widget child) => MediaQuery(
  data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
  child: child,
);

/// ようこそ, "welcome", landing sign by sign on a ticket.
class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) => _fixed(
    context,
    Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: DotsPainter(Dots.halo, color: KColors.line, gap: 12),
          ),
        ),
        SizedBox(
          width: 280,
          child: Reveal(
            child: Ticket(
              body: Padding(
                padding: const EdgeInsets.fromLTRB(14, 16, 14, 8),
                child: Column(
                  children: [
                    const Pop(from: 0.4, child: KippuMark(size: 68)),
                    const SizedBox(height: 4),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (final (i, sign) in ['よ', 'う', 'こ', 'そ'].indexed)
                            Reveal(
                              order: 4 + i * 3,
                              child: Text(
                                sign,
                                style: KText.serif(
                                  size: 46,
                                  weight: FontWeight.w700,
                                  height: 1.25,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              stub: Padding(
                padding: const EdgeInsets.symmetric(vertical: 11),
                child: Text(
                  'yōkoso · ${tr.introChapterWelcome}'.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: KText.mono(size: 11, letterSpacing: 2),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// A small card leaning one way and the other, as the finger would.
class _ThrownCard extends StatefulWidget {
  const _ThrownCard();

  @override
  State<_ThrownCard> createState() => _ThrownCardState();
}

class _ThrownCardState extends State<_ThrownCard>
    with SingleTickerProviderStateMixin {
  late final _swing = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A few swings, then still, to spare the battery.
    if (!stillness(context) && !_swing.isAnimating && _swing.value == 0) {
      _swing.repeat(count: 4);
    }
  }

  @override
  void dispose() {
    _swing.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _fixed(
    context,
    // Left and right are where the finger goes, in any language.
    Directionality(
      textDirection: TextDirection.ltr,
      child: AnimatedBuilder(
        animation: _swing,
        builder: (context, _) {
          final x = math.sin(_swing.value * math.pi * 2);
          return Row(
            children: [
              _way(Icons.west, tr.ratingAgain, lit: x < -0.4),
              Expanded(
                child: Transform.translate(
                  offset: Offset(x * 16, 0),
                  child: Transform.rotate(
                    angle: x * 0.07,
                    alignment: Alignment.bottomCenter,
                    child: Center(
                      child: Container(
                        width: 124,
                        height: 196,
                        alignment: Alignment.center,
                        decoration: framed(width: 4, shadow: 6),
                        child: Text('水', style: KText.serif(size: 84)),
                      ),
                    ),
                  ),
                ),
              ),
              _way(Icons.east, tr.ratingGood, lit: x > 0.4),
            ],
          );
        },
      ),
    ),
  );

  Widget _way(IconData icon, String label, {required bool lit}) => Container(
    width: 82,
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
    color: lit ? KColors.ink : Colors.transparent,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 30, color: lit ? KColors.card : KColors.ink),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label.toUpperCase(),
            style: KText.mono(
              size: 12,
              weight: FontWeight.w700,
              color: lit ? KColors.card : KColors.ink,
            ),
          ),
        ),
      ],
    ),
  );
}

/// The first days of a kanji, one stub each.
class _Ladder extends StatelessWidget {
  const _Ladder();

  @override
  Widget build(BuildContext context) {
    final stops = [tr.tutToday, for (final d in earlyReviews) '+$d', '…'];
    return _fixed(
      context,
      Center(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final (i, stop) in stops.indexed)
                Reveal(
                  order: i * 2,
                  child: Container(
                    width: 60,
                    height: 70.0 + i * 32,
                    padding: const EdgeInsets.all(5),
                    alignment: Alignment.topCenter,
                    decoration: framed(filled: i == 0, width: 3),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        stop.toUpperCase(),
                        style: KText.mono(
                          size: 16,
                          weight: FontWeight.w700,
                          color: i == 0 ? KColors.card : KColors.ink,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The two numbers of a day.
class _Daily extends StatelessWidget {
  const _Daily({required this.fresh, required this.reviews});

  final int fresh, reviews;

  @override
  Widget build(BuildContext context) => _fixed(
    context,
    Row(
      children: [
        Expanded(child: _number('$fresh', tr.tutNew, filled: true)),
        const SizedBox(width: 18),
        Expanded(child: _number('$reviews', tr.tutReviews)),
      ],
    ),
  );

  Widget _number(String n, String label, {bool filled = false}) {
    final fg = filled ? KColors.card : KColors.ink;
    return Container(
      height: 170,
      padding: const EdgeInsets.all(10),
      decoration: framed(filled: filled, width: 4, shadow: 6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            n,
            style: KText.serif(
              size: 72,
              weight: FontWeight.w700,
              color: fg,
              height: 1.1,
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label.toUpperCase(),
              style: KText.mono(size: 12, letterSpacing: 2, color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// The three places of the app, and いってらっしゃい: what is said to someone
/// setting out.
class _Departure extends StatelessWidget {
  const _Departure();

  @override
  Widget build(BuildContext context) => _fixed(
    context,
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final (i, glyph) in ['級', 'あ', '!'].indexed)
              Reveal(
                order: i * 2,
                child: Container(
                  width: 90,
                  height: 112,
                  alignment: Alignment.center,
                  decoration: framed(filled: i == 0, width: 4, shadow: 5),
                  child: Text(
                    glyph,
                    style: KText.serif(
                      size: 48,
                      color: i == 0 ? KColors.card : KColors.ink,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 30),
        Pop(
          from: 1.6,
          duration: const Duration(milliseconds: 520),
          child: Transform.rotate(
            angle: -0.05,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: framed(width: 3, shadow: 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'いってらっしゃい',
                    style: KText.serif(size: 24, weight: FontWeight.w700),
                  ),
                  Text(
                    'itterasshai · ${tr.introBonVoyage}'.toUpperCase(),
                    style: KText.mono(size: 10, letterSpacing: 1.5),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
