import 'dart:math';

enum KanaScript { hiragana, katakana }

/// One kana and the ways of writing its reading in Latin letters.
class Gana {
  final String char;

  /// Hepburn first; other spellings people type follow.
  final List<String> readings;

  const Gana(this.char, this.readings);

  String get romaji => readings.first;
}

/// A line of the gojūon table. Empty places (yi, ye…) are null.
class KanaRow {
  final List<Gana?> cells;

  /// Rows with dakuten or handakuten marks (が, ぱ…).
  final bool marked;

  const KanaRow(this.cells, {this.marked = false});

  List<Gana> get gana => cells.whereType<Gana>().toList();
}

// Hiragana, then the reading, with other accepted spellings after a slash.
const _plain = [
  'あ:a い:i う:u え:e お:o',
  'か:ka き:ki く:ku け:ke こ:ko',
  'さ:sa し:shi/si す:su せ:se そ:so',
  'た:ta ち:chi/ti つ:tsu/tu て:te と:to',
  'な:na に:ni ぬ:nu ね:ne の:no',
  'は:ha ひ:hi ふ:fu/hu へ:he ほ:ho',
  'ま:ma み:mi む:mu め:me も:mo',
  'や:ya _ ゆ:yu _ よ:yo',
  'ら:ra り:ri る:ru れ:re ろ:ro',
  'わ:wa _ _ _ を:wo/o',
  'ん:n/nn _ _ _ _',
];

const _marked = [
  'が:ga ぎ:gi ぐ:gu げ:ge ご:go',
  'ざ:za じ:ji/zi ず:zu ぜ:ze ぞ:zo',
  'だ:da ぢ:ji/di づ:zu/du で:de ど:do',
  'ば:ba び:bi ぶ:bu べ:be ぼ:bo',
  'ぱ:pa ぴ:pi ぷ:pu ぺ:pe ぽ:po',
];

// Katakana sit a fixed distance after hiragana in Unicode.
Gana? _cell(String spec, KanaScript script) {
  if (spec == '_') return null;
  final parts = spec.split(':');
  var code = parts[0].runes.first;
  if (script == KanaScript.katakana) code += 0x60;
  return Gana(String.fromCharCode(code), parts[1].split('/'));
}

/// The table of [script], with the marked rows when [marked] is true.
List<KanaRow> kanaRows(KanaScript script, {bool marked = false}) => [
  for (final line in _plain)
    KanaRow([for (final c in line.split(' ')) _cell(c, script)]),
  if (marked)
    for (final line in _marked)
      KanaRow([for (final c in line.split(' ')) _cell(c, script)],
          marked: true),
];

/// Every kana of [scripts].
List<Gana> allKana(Iterable<KanaScript> scripts, {bool marked = false}) => [
  for (final s in scripts)
    for (final row in kanaRows(s, marked: marked)) ...row.gana,
];

enum AnswerState { correct, partial, wrong }

/// A round in which every kana has to be answered right once. A missed one
/// goes to the back of the queue and costs [penalty].
class KanaRound {
  static const penalty = Duration(seconds: 5);

  final List<Gana> _queue;
  final int total;
  final _missed = <String, Gana>{};
  int _mistakes = 0;

  KanaRound(Iterable<Gana> kana, {Random? random})
      : _queue = kana.toList()..shuffle(random),
        total = kana.length;

  Gana? get current => _queue.isEmpty ? null : _queue.first;
  bool get isDone => _queue.isEmpty;
  int get remaining => _queue.length;
  int get mistakes => _mistakes;
  Duration get penalties => penalty * _mistakes;

  /// The kana missed at least once.
  List<Gana> get missed => _missed.values.toList();

  /// How [typed] stands against the current kana: done, still possible, or
  /// already a mistake. Does not change the round.
  AnswerState judge(String typed) {
    final t = typed.trim().toLowerCase();
    final answers = current?.readings ?? const <String>[];
    if (t.isEmpty) return AnswerState.partial;
    if (answers.contains(t)) return AnswerState.correct;
    return answers.any((a) => a.startsWith(t))
        ? AnswerState.partial
        : AnswerState.wrong;
  }

  /// Records an answer for the current kana. Returns whether it was right.
  bool answer(String reading) {
    final gana = current;
    if (gana == null) return false;
    final right = judge(reading) == AnswerState.correct;
    _queue.removeAt(0);
    if (!right) {
      _mistakes++;
      _missed[gana.char] = gana;
      _queue.add(gana);
    }
    return right;
  }
}

/// [count] different readings to pick from, one of them right for [answer].
List<String> readingChoices(
  Gana answer,
  List<Gana> pool, {
  int count = 6,
  Random? random,
}) {
  final others = {
    for (final g in pool)
      if (!answer.readings.contains(g.romaji)) g.romaji,
  }.toList()
    ..shuffle(random);
  return [answer.romaji, ...others.take(count - 1)]..shuffle(random);
}
