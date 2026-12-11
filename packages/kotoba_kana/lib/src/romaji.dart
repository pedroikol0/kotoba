/// Hepburn romanisation of hiragana and katakana.
///
/// Reading notation from KANJIDIC2 is understood: `-` (affix marker) is
/// dropped and `.` (stem/okurigana boundary) is kept, so `た.る` becomes
/// `ta.ru`. Anything that is not kana passes through unchanged.
String toRomaji(String input) {
  final chars = _toHiragana(input);
  final out = StringBuffer();
  var sokuon = false;
  var i = 0;

  /// Emits [syllable], doubling its first consonant after a っ.
  void emit(String syllable) {
    if (sokuon) {
      if (syllable.startsWith('ch')) {
        out.write('t');
      } else if (syllable.isNotEmpty && !_vowels.contains(syllable[0])) {
        out.write(syllable[0]);
      }
      sokuon = false;
    }
    out.write(syllable);
  }

  while (i < chars.length) {
    final c = chars[i];

    if (c == '-') {
      i++;
      continue;
    }
    if (c == 'っ') {
      sokuon = true;
      i++;
      continue;
    }
    if (c == 'ー') {
      _lengthen(out);
      i++;
      continue;
    }
    if (c == 'ん') {
      // ん before a vowel or y needs an apostrophe: hon'ya, kin'en.
      final next = i + 1 < chars.length ? chars[i + 1] : '';
      final nextRomaji = _syllableAt(chars, i + 1)?.$1 ?? '';
      final needsMark = next.isNotEmpty &&
          nextRomaji.isNotEmpty &&
          (_vowels.contains(nextRomaji[0]) || nextRomaji[0] == 'y');
      emit(needsMark ? "n'" : 'n');
      i++;
      continue;
    }

    final syllable = _syllableAt(chars, i);
    if (syllable != null) {
      emit(syllable.$1);
      i += syllable.$2;
      continue;
    }

    // Not kana: pass through.
    out.write(c);
    i++;
  }
  return out.toString();
}

const _vowels = {'a', 'i', 'u', 'e', 'o'};

/// Returns (romaji, characters consumed) for the syllable at [i], or null.
(String, int)? _syllableAt(List<String> chars, int i) {
  if (i >= chars.length) return null;
  final c = chars[i];
  final next = i + 1 < chars.length ? chars[i + 1] : '';

  // Foreign-sound combinations such as ふぁ, てぃ, しぇ.
  final combo = _combos['$c$next'];
  if (combo != null) return (combo, 2);

  // Yoon: きゃ, しゅ, ちょ ...
  final stem = _yoonStems[c];
  if (stem != null && 'ゃゅょ'.contains(next) && next.isNotEmpty) {
    final vowel = const {'ゃ': 'a', 'ゅ': 'u', 'ょ': 'o'}[next]!;
    final soft = stem == 'sh' || stem == 'ch' || stem == 'j';
    return (soft ? '$stem$vowel' : '${stem}y$vowel', 2);
  }

  final base = _base[c];
  if (base != null) return (base, 1);
  return null;
}

/// ー repeats the previous vowel, marked with a macron: コーヒー → kōhī.
void _lengthen(StringBuffer out) {
  final s = out.toString();
  if (s.isEmpty) return;
  const macrons = {'a': 'ā', 'i': 'ī', 'u': 'ū', 'e': 'ē', 'o': 'ō'};
  final last = s[s.length - 1];
  final m = macrons[last];
  if (m == null) return;
  out
    ..clear()
    ..write(s.substring(0, s.length - 1))
    ..write(m);
}

/// Katakana to hiragana, keeping ー and splitting the input into characters.
List<String> _toHiragana(String input) {
  final result = <String>[];
  for (final rune in input.runes) {
    if (rune >= 0x30A1 && rune <= 0x30F6) {
      result.add(String.fromCharCode(rune - 0x60));
    } else {
      result.add(String.fromCharCode(rune));
    }
  }
  return result;
}

const _base = {
  'あ': 'a', 'い': 'i', 'う': 'u', 'え': 'e', 'お': 'o',
  'か': 'ka', 'き': 'ki', 'く': 'ku', 'け': 'ke', 'こ': 'ko',
  'さ': 'sa', 'し': 'shi', 'す': 'su', 'せ': 'se', 'そ': 'so',
  'た': 'ta', 'ち': 'chi', 'つ': 'tsu', 'て': 'te', 'と': 'to',
  'な': 'na', 'に': 'ni', 'ぬ': 'nu', 'ね': 'ne', 'の': 'no',
  'は': 'ha', 'ひ': 'hi', 'ふ': 'fu', 'へ': 'he', 'ほ': 'ho',
  'ま': 'ma', 'み': 'mi', 'む': 'mu', 'め': 'me', 'も': 'mo',
  'や': 'ya', 'ゆ': 'yu', 'よ': 'yo',
  'ら': 'ra', 'り': 'ri', 'る': 'ru', 'れ': 're', 'ろ': 'ro',
  'わ': 'wa', 'ゐ': 'i', 'ゑ': 'e', 'を': 'o',
  'が': 'ga', 'ぎ': 'gi', 'ぐ': 'gu', 'げ': 'ge', 'ご': 'go',
  'ざ': 'za', 'じ': 'ji', 'ず': 'zu', 'ぜ': 'ze', 'ぞ': 'zo',
  'だ': 'da', 'ぢ': 'ji', 'づ': 'zu', 'で': 'de', 'ど': 'do',
  'ば': 'ba', 'び': 'bi', 'ぶ': 'bu', 'べ': 'be', 'ぼ': 'bo',
  'ぱ': 'pa', 'ぴ': 'pi', 'ぷ': 'pu', 'ぺ': 'pe', 'ぽ': 'po',
  'ゔ': 'vu',
  'ぁ': 'a', 'ぃ': 'i', 'ぅ': 'u', 'ぇ': 'e', 'ぉ': 'o',
  'ゃ': 'ya', 'ゅ': 'yu', 'ょ': 'yo', 'ゎ': 'wa',
};

/// Consonant stems of the i-row syllables that take ゃ/ゅ/ょ.
const _yoonStems = {
  'き': 'k', 'し': 'sh', 'ち': 'ch', 'に': 'n', 'ひ': 'h', 'み': 'm',
  'り': 'r', 'ぎ': 'g', 'じ': 'j', 'ぢ': 'j', 'び': 'b', 'ぴ': 'p',
};

const _combos = {
  'ふぁ': 'fa', 'ふぃ': 'fi', 'ふぇ': 'fe', 'ふぉ': 'fo',
  'てぃ': 'ti', 'でぃ': 'di', 'とぅ': 'tu', 'どぅ': 'du',
  'うぃ': 'wi', 'うぇ': 'we', 'うぉ': 'wo',
  'しぇ': 'she', 'ちぇ': 'che', 'じぇ': 'je',
  'ゔぁ': 'va', 'ゔぃ': 'vi', 'ゔぇ': 've', 'ゔぉ': 'vo',
  'つぁ': 'tsa', 'つぃ': 'tsi', 'つぇ': 'tse', 'つぉ': 'tso',
};
