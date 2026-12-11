import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../controllers/study_controller.dart' show dailyNewLimit;
import '../format.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';
import 'study_page.dart';
import 'modules_page.dart';
import '../widgets/voice_picker.dart';
import 'credits_page.dart';
import '../widgets/kotoba_logo.dart';
import 'kanji_detail_page.dart';

class LevelSelectionPage extends StatefulWidget {
  const LevelSelectionPage({super.key});

  @override
  State<LevelSelectionPage> createState() => _LevelSelectionPageState();
}

class _LevelSelectionPageState extends State<LevelSelectionPage> {
  static const _levels = [
    ('N5', 'Beginner'),
    ('N4', 'Elementary'),
    ('N3', 'Intermediate'),
    ('N2', 'Pre-advanced'),
    ('N1', 'Advanced'),
  ];

  late final Map<String, Future<List<Kanji>>> _data;

  @override
  void initState() {
    super.initState();
    final repo = KanjiRepository();
    _data = {
      for (final (level, _) in _levels)
        level: repo.loadJLPT(level).catchError((_) => <Kanji>[]),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            const _Ticker(),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(24, 40, 24, 64),
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 40),
                      const _TodayPanel(),
                      const SizedBox(height: 32),
                      const _StatsRow(),
                      const SizedBox(height: 20),
                      const _StreakStrip(),
                      const SizedBox(height: 40),
                      _KanjiOfTheDay(future: _data['N5']!),
                      const SizedBox(height: 48),
                      const KSectionLabel('SHELVES'),
                      const SizedBox(height: 24),
                      for (final (level, label) in _levels)
                        _LevelTile(
                          level: level,
                          label: label,
                          future: _data[level]!,
                        ),
                      const SizedBox(height: 28),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _FooterLink('VOICE', () => showVoicePicker(context)),
                          const SizedBox(width: 28),
                          _FooterLink(
                            'CREDITS',
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CreditsPage(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Center(
                        child: Text(
                          'Slow and steady.',
                          style: KText.serif(
                            size: 14,
                            color: KColors.inkFaint,
                            style: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const KotobaLogo(size: 72),
        const SizedBox(height: 18),
        Text('LEARN. JAPANESE.', style: KText.label(size: 11)),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _FooterLink(this.text, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: KColors.ink, width: 2)),
        ),
        child: Text(
          text,
          style: KText.mono(
            size: 12,
            weight: FontWeight.w700,
            letterSpacing: 3,
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── ticker ─────────────────────────

class _Ticker extends StatefulWidget {
  const _Ticker();

  @override
  State<_Ticker> createState() => _TickerState();
}

class _TickerState extends State<_Ticker> with SingleTickerProviderStateMixin {
  static const _text = '言葉  /  KOTOBA  /  日本語  /  漢字  /  毎日  /  ';

  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 30),
  )..repeat();

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = KText.mono(
      size: 12,
      weight: FontWeight.w500,
      letterSpacing: 2,
      color: KColors.card,
    );
    final unit = (TextPainter(
      text: TextSpan(text: _text, style: style),
      textDirection: TextDirection.ltr,
    )..layout()).width;
    final copies = (MediaQuery.of(context).size.width / unit).ceil() + 2;

    return Container(
      height: 34,
      color: KColors.ink,
      alignment: Alignment.centerLeft,
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _anim,
          builder: (context, child) => OverflowBox(
            alignment: Alignment.centerLeft,
            minWidth: 0,
            maxWidth: double.infinity,
            child: Transform.translate(
              offset: Offset(-unit * _anim.value, 0),
              child: child,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < copies; i++)
                Text(_text, style: style, softWrap: false),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── today ─────────────────────────

/// What to do today: reviews that are due plus new kanji, in one session.
class _TodayPanel extends StatelessWidget {
  const _TodayPanel();

  @override
  Widget build(BuildContext context) {
    final srs = SrsRepository();
    return ListenableBuilder(
      listenable: Listenable.merge([
        Hive.box('srs_cards').listenable(),
        Hive.box('srs_meta').listenable(),
      ]),
      builder: (context, _) {
        final now = DateTime.now();
        final due = srs.stats(now).dueToday;
        final newLeft = (dailyNewLimit - srs.newToday(now)).clamp(
          0,
          dailyNewLimit,
        );
        final hasWork = due + newLeft > 0;
        final next = srs.nextDue(now);

        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: KColors.ink, width: 4),
            boxShadow: [
              BoxShadow(
                color: KColors.ink,
                offset: const Offset(7, 7),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: KColors.ink,
                padding: const EdgeInsets.fromLTRB(24, 22, 24, 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TODAY',
                      style: KText.label(color: KColors.card, size: 11),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '$due',
                          style: KText.serif(
                            size: 76,
                            weight: FontWeight.w700,
                            color: KColors.card,
                            height: 1,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          '+ $newLeft',
                          style: KText.serif(
                            size: 40,
                            weight: FontWeight.w700,
                            color: KColors.card,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'REVIEWS DUE  +  NEW KANJI',
                      style: KText.mono(
                        size: 11,
                        letterSpacing: 2,
                        color: KColors.inkFaint,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: hasWork
                    ? () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const StudyPage()),
                      )
                    : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 24,
                  ),
                  color: KColors.card,
                  alignment: Alignment.centerLeft,
                  child: hasWork
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'START SESSION',
                              style: KText.mono(
                                size: 13,
                                weight: FontWeight.w700,
                                letterSpacing: 4,
                              ),
                            ),
                            const Icon(Icons.arrow_forward, size: 20),
                          ],
                        )
                      : Text(
                          next == null
                              ? 'ALL DONE FOR TODAY'
                              : 'ALL DONE  ·  NEXT ${whenLabel(next, now).toUpperCase()}',
                          style: KText.mono(
                            size: 12,
                            weight: FontWeight.w500,
                            letterSpacing: 2,
                            color: KColors.inkSoft,
                          ),
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ───────────────────────── stats ─────────────────────────

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box('srs_cards').listenable(),
      builder: (context, box, _) {
        final st = SrsRepository().stats(DateTime.now());
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: KColors.ink, width: 2.5),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _StatCell('${st.seen}', 'SEEN')),
                Container(width: 2.5, color: KColors.ink),
                Expanded(child: _StatCell('${st.known}', 'KNOWN')),
                Container(width: 2.5, color: KColors.ink),
                Expanded(child: _StatCell('${st.reviews}', 'REVIEWS')),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Days in a row you studied, and the last seven days as a row of stamps.
class _StreakStrip extends StatelessWidget {
  const _StreakStrip();

  static const _names = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box('srs_meta').listenable(keys: ['study_days']),
      builder: (context, box, _) {
        final srs = SrsRepository();
        final now = DateTime.now();
        final streak = srs.streak(now);
        final week = srs.lastDays(now);

        return Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
          decoration: BoxDecoration(
            border: Border.all(color: KColors.ink, width: 2.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$streak',
                    style: KText.serif(
                      size: 34,
                      weight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      streak == 1 ? 'DAY IN A ROW' : 'DAYS IN A ROW',
                      style: KText.label(size: 10),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  for (var i = 0; i < week.length; i++)
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            height: 30,
                            margin: EdgeInsets.only(
                              right: i == week.length - 1 ? 0 : 6,
                            ),
                            decoration: BoxDecoration(
                              color: week[i] ? KColors.ink : KColors.card,
                              border: Border.all(
                                color: i == week.length - 1
                                    ? KColors.ink
                                    : KColors.inkFaint,
                                width: i == week.length - 1 ? 2.5 : 1.5,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: week[i]
                                ? Icon(
                                    Icons.check,
                                    size: 16,
                                    color: KColors.card,
                                  )
                                : null,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _names[now
                                    .subtract(
                                      Duration(days: week.length - 1 - i),
                                    )
                                    .weekday -
                                1],
                            style: KText.mono(
                              size: 8.5,
                              letterSpacing: 1,
                              color: KColors.inkSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'ONE MISSED DAY IS FORGIVEN.',
                style: KText.mono(
                  size: 9.5,
                  letterSpacing: 1.5,
                  color: KColors.inkFaint,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatCell extends StatelessWidget {
  final String value;
  final String label;
  const _StatCell(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: KText.serif(size: 34, weight: FontWeight.w700, height: 1),
          ),
          const SizedBox(height: 8),
          Text(label, style: KText.label(size: 10)),
        ],
      ),
    );
  }
}

// ───────────────────────── kanji of the day ─────────────────────────

class _KanjiOfTheDay extends StatelessWidget {
  final Future<List<Kanji>> future;
  const _KanjiOfTheDay({required this.future});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Kanji>>(
      future: future,
      builder: (context, snap) {
        final list = snap.data;
        if (list == null || list.isEmpty) return const SizedBox.shrink();
        final day = DateTime.now().difference(DateTime(2024)).inDays;
        final k = list[day % list.length];

        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => KanjiDetailPage(kanji: k)),
          ),
          child: Container(
            decoration: paperDecoration(shadowOffset: 5),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 120,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(color: KColors.ink, width: 2.5),
                      ),
                    ),
                    child: Text(
                      k.kanji,
                      style: KText.serif(
                        size: 72,
                        weight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'KANJI OF THE DAY',
                            style: KText.label(size: 10),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            k.meanings.take(2).join(', ').toUpperCase(),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: KText.serif(
                              size: 24,
                              weight: FontWeight.w700,
                              height: 1.05,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${k.mainReading}  ·  ${k.strokes} ${k.strokes == 1 ? 'stroke' : 'strokes'}',
                            style: KText.mono(size: 12, color: KColors.inkSoft),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ───────────────────────── level tiles ─────────────────────────

class _LevelTile extends StatelessWidget {
  final String level;
  final String label;
  final Future<List<Kanji>> future;

  const _LevelTile({
    required this.level,
    required this.label,
    required this.future,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Kanji>>(
      future: future,
      builder: (context, snapshot) {
        final list = snapshot.data;
        final ready = list != null && list.isNotEmpty;
        final color = KColors.level(level);

        return Padding(
          padding: const EdgeInsets.only(bottom: 22),
          child: Opacity(
            opacity: list == null || ready ? 1 : 0.5,
            child: GestureDetector(
              onTap: ready
                  ? () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => level == 'N5'
                            ? const ModulesPage(level: 'N5')
                            : StudyPage(level: level),
                      ),
                    )
                  : null,
              child: Container(
                decoration: paperDecoration(shadowOffset: 4),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        width: 72,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: color,
                          border: Border(
                            right: BorderSide(color: KColors.ink, width: 2.5),
                          ),
                        ),
                        child: Text(
                          level,
                          style: KText.mono(
                            size: 20,
                            weight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 18, 16, 18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                label,
                                style: KText.serif(
                                  size: 22,
                                  weight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (ready)
                                _Progress(list: list)
                              else
                                Text(
                                  list == null ? '' : 'COMING SOON',
                                  style: KText.label(size: 10.5),
                                ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 18),
                        child: Icon(
                          ready ? Icons.arrow_forward : Icons.lock_outline,
                          size: 20,
                          color: KColors.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Progress extends StatelessWidget {
  final List<Kanji> list;
  const _Progress({required this.list});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box('srs_cards').listenable(),
      builder: (context, box, _) {
        final seen = list.where((k) => box.containsKey(k.kanji)).length;
        final fraction = list.isEmpty ? 0.0 : seen / list.length;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 10,
              decoration: BoxDecoration(
                border: Border.all(color: KColors.ink, width: 2),
              ),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: fraction.clamp(0.0, 1.0),
                child: Container(color: KColors.ink),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$seen / ${list.length}',
              style: KText.mono(
                size: 11,
                letterSpacing: 1.5,
                color: KColors.inkSoft,
              ),
            ),
          ],
        );
      },
    );
  }
}
