import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../controllers/study_controller.dart' show dailyNewLimit;
import '../format.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';
import 'study_page.dart';
import '../widgets/voice_picker.dart';
import 'credits_page.dart';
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
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 48),
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 28),
                      const _TodayPanel(),
                      const SizedBox(height: 24),
                      const _StatsRow(),
                      const SizedBox(height: 28),
                      _KanjiOfTheDay(future: _data['N5']!),
                      const SizedBox(height: 34),
                      const KSectionLabel('CHOOSE YOUR SHELF'),
                      const SizedBox(height: 20),
                      for (final (level, label) in _levels)
                        _LevelTile(
                          level: level,
                          label: label,
                          future: _data[level]!,
                        ),
                      const SizedBox(height: 18),
                      Center(
                        child: TextButton.icon(
                          onPressed: () => showVoicePicker(context),
                          icon: Icon(
                            Icons.volume_up_outlined,
                            size: 16,
                            color: KColors.inkSoft,
                          ),
                          label: Text(
                            'Choose voice',
                            style: KText.serif(
                              size: 14,
                              color: KColors.inkSoft,
                              style: FontStyle.italic,
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: TextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CreditsPage(),
                            ),
                          ),
                          child: Text(
                            'Credits',
                            style: KText.serif(
                              size: 14,
                              color: KColors.inkSoft,
                              style: FontStyle.italic,
                            ),
                          ),
                        ),
                      ),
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
        Transform.rotate(
          angle: -0.05,
          child: Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: paperDecoration(
              color: KColors.vermilion,
              radius: 10,
              shadowOffset: 3,
              borderColor: KColors.vermilion,
            ),
            child: Text(
              '言',
              style: KText.serif(
                size: 38,
                weight: FontWeight.w600,
                color: KColors.card,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Kotoba',
          style: KText.serif(
            size: 44,
            weight: FontWeight.w600,
            letterSpacing: -1,
            height: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'A quiet place to learn Japanese.',
          style: KText.serif(
            size: 15,
            color: KColors.inkSoft,
            style: FontStyle.italic,
          ),
        ),
      ],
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
  static const _text = '言葉  •  KOTOBA  •  日本語  •  N5  •  漢字  •  毎日  •  ';

  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  )..repeat();

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = KText.serif(
      size: 14,
      color: KColors.inkSoft,
      style: FontStyle.italic,
    );
    final unit = (TextPainter(
      text: TextSpan(text: _text, style: style),
      textDirection: TextDirection.ltr,
    )..layout()).width;
    final copies = (MediaQuery.of(context).size.width / unit).ceil() + 2;

    return Container(
      height: 34,
      decoration: BoxDecoration(
        color: KColors.card,
        border: Border(
          bottom: BorderSide(color: KColors.borderColor, width: kt.border),
        ),
      ),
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

// ───────────────────────── stats ─────────────────────────

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box('srs_cards').listenable(),
      builder: (context, box, _) {
        final st = SrsRepository().stats(DateTime.now());
        return Row(
          children: [
            Expanded(child: _StatTile('${st.seen}', 'KANJI SEEN')),
            const SizedBox(width: 12),
            Expanded(child: _StatTile('${st.known}', 'KNOWN')),
            const SizedBox(width: 12),
            Expanded(child: _StatTile('${st.reviews}', 'REVIEWS')),
          ],
        );
      },
    );
  }
}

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
          padding: const EdgeInsets.all(20),
          decoration: paperDecoration(radius: 20, shadowOffset: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TODAY', style: KText.label(color: KColors.vermilion)),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _Count(due, 'reviews due'),
                  const SizedBox(width: 32),
                  _Count(newLeft, 'new kanji'),
                ],
              ),
              const SizedBox(height: 18),
              if (hasWork)
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const StudyPage()),
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    decoration: paperDecoration(
                      color: KColors.vermilion,
                      radius: 28,
                      shadowOffset: 3,
                      borderColor: KColors.vermilion,
                    ),
                    child: Text(
                      'START SESSION',
                      style: KText.label(color: KColors.card, size: 11.5),
                    ),
                  ),
                )
              else
                Text(
                  next == null
                      ? 'All done for today.'
                      : 'All done for today. Next review ${whenLabel(next, now)}.',
                  style: KText.serif(
                    size: 15,
                    color: KColors.inkSoft,
                    style: FontStyle.italic,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Count extends StatelessWidget {
  final int value;
  final String label;
  const _Count(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$value',
          style: KText.serif(size: 44, weight: FontWeight.w700, height: 1),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: KText.serif(
            size: 14,
            color: KColors.inkSoft,
            style: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  const _StatTile(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: paperDecoration(radius: 12, shadowOffset: 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: KText.serif(size: 30, weight: FontWeight.w700, height: 1),
          ),
          const SizedBox(height: 6),
          Text(label, style: KText.label(color: KColors.ink, size: 10)),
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
        final tint = KColors.level(k.jlpt);

        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => KanjiDetailPage(kanji: k)),
          ),
          child: Container(
            decoration: paperDecoration(radius: 16, shadowOffset: 4),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 110,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Color.lerp(tint, KColors.card, 0.5),
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(kr(16)),
                      ),
                      border: Border(
                        right: BorderSide(
                          color: KColors.borderColor,
                          width: kt.border,
                        ),
                      ),
                    ),
                    child: Text(
                      k.kanji,
                      style: KText.serif(
                        size: 64,
                        weight: FontWeight.w500,
                        height: 1.2,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'KANJI OF THE DAY',
                            style: KText.label(
                              color: KColors.vermilion,
                              size: 10.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            k.meanings.join(', '),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: KText.serif(
                              size: 22,
                              weight: FontWeight.w600,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${k.mainReading}  ·  ${k.strokes} ${k.strokes == 1 ? 'stroke' : 'strokes'}',
                            style: KText.serif(
                              size: 14,
                              color: KColors.inkSoft,
                              style: FontStyle.italic,
                            ),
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
          padding: const EdgeInsets.only(bottom: 18),
          child: Opacity(
            opacity: list == null || ready ? 1 : 0.55,
            child: GestureDetector(
              onTap: ready
                  ? () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StudyPage(level: level),
                      ),
                    )
                  : null,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: paperDecoration(radius: 16, shadowOffset: 4),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: KColors.ink.withValues(alpha: 0.18),
                          width: 1.2,
                        ),
                      ),
                      child: Text(
                        level,
                        style: KText.serif(size: 19, weight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            label,
                            style: KText.serif(
                              size: 20,
                              weight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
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
                    const SizedBox(width: 12),
                    Icon(
                      ready ? Icons.arrow_forward : Icons.lock_outline,
                      size: 18,
                      color: KColors.inkFaint,
                    ),
                  ],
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
              height: 6,
              decoration: BoxDecoration(
                color: KColors.line.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(3),
              ),
              child: fraction == 0
                  ? null
                  : FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: fraction.clamp(0.0, 1.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: KColors.vermilion,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 5),
            Text(
              '$seen / ${list.length} KANJI',
              style: KText.label(color: KColors.ink, size: 10),
            ),
          ],
        );
      },
    );
  }
}
