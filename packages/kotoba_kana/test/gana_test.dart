import 'dart:math';
import 'package:kotoba_kana/kotoba_kana.dart';
import 'package:test/test.dart';

void main() {
  test('46 basic kana per script, 25 more with marks', () {
    for (final s in KanaScript.values) {
      expect(allKana([s]), hasLength(46));
      expect(allKana([s], marked: true), hasLength(71));
    }
    expect(allKana(KanaScript.values, marked: true), hasLength(142));
  });

  test('readings agree with the romaji converter', () {
    for (final g in allKana(KanaScript.values, marked: true)) {
      expect(g.readings, contains(toRomaji(g.char)), reason: g.char);
    }
  });

  test('katakana mirrors hiragana', () {
    expect(allKana([KanaScript.katakana]).first.char, 'ア');
    expect(allKana([KanaScript.katakana]).last.char, 'ン');
  });

  test('typing is judged letter by letter', () {
    final round = KanaRound([const Gana('し', ['shi', 'si'])]);
    expect(round.judge('s'), AnswerState.partial);
    expect(round.judge('SHI'), AnswerState.correct);
    expect(round.judge('si'), AnswerState.correct);
    expect(round.judge('sa'), AnswerState.wrong);
  });

  test('a missed kana comes back and costs five seconds', () {
    final round = KanaRound(allKana([KanaScript.hiragana]).take(3),
        random: Random(1));
    final first = round.current!;
    expect(round.answer('xx'), isFalse);
    expect(round.remaining, 3);
    expect(round.penalties, const Duration(seconds: 5));
    while (!round.isDone) {
      expect(round.answer(round.current!.romaji), isTrue);
    }
    expect(round.missed.single.char, first.char);
  });

  test('choices are distinct and hold exactly one right answer', () {
    final pool = allKana(KanaScript.values, marked: true);
    for (final g in pool) {
      final c = readingChoices(g, pool, random: Random(2));
      expect(c.toSet(), hasLength(6));
      expect(c.where(g.readings.contains), hasLength(1), reason: g.char);
    }
  });
}
