/// The reading of one character of a sentence, taken from Tatoeba/JMdict
/// furigana such as `[中国|ちゅう|ごく]へ[行|い]く`.
class CharReading {
  /// Kana reading. For a word read as a whole (今日 → きょう) this is the
  /// whole word's reading.
  final String reading;

  /// The word this reading belongs to when it can't be split per character.
  final String? word;

  const CharReading(this.reading, [this.word]);
}

/// Maps every UTF-16 position of [japanese] to its reading, or null where the
/// furigana says nothing (kana, punctuation, or no/invalid furigana).
List<CharReading?> parseSentenceReadings(
  String japanese,
  String? furigana, {
  String reading = '',
}) {
  final result = List<CharReading?>.filled(japanese.length, null);
  if (furigana == null || furigana.isEmpty) {
    return _alignWithReading(japanese, reading);
  }

  final pattern = RegExp(r'\[([^\]|]+)\|([^\]]+)\]');
  var pos = 0;
  var last = 0;
  for (final m in pattern.allMatches(furigana)) {
    final plain = furigana.substring(last, m.start);
    if (!japanese.startsWith(plain, pos)) {
      return List<CharReading?>.filled(japanese.length, null);
    }
    pos += plain.length;

    final word = m.group(1)!;
    final parts = m.group(2)!.split('|');
    if (!japanese.startsWith(word, pos)) {
      return List<CharReading?>.filled(japanese.length, null);
    }
    if (parts.length == word.length) {
      for (var i = 0; i < word.length; i++) {
        result[pos + i] = CharReading(parts[i]);
      }
    } else {
      final whole = parts.join();
      for (var i = 0; i < word.length; i++) {
        result[pos + i] = CharReading(whole, word);
      }
    }
    pos += word.length;
    last = m.end;
  }
  return result;
}

bool _isKanjiUnit(int c) => (c >= 0x4E00 && c <= 0x9FFF) || c == 0x3005;

/// Fallback when there is no furigana: the kana of the sentence are anchors
/// in its hiragana [reading]; what lies between two anchors is the reading of
/// the kanji run between them. Gives word-level readings, not per kanji.
List<CharReading?> _alignWithReading(String japanese, String reading) {
  final result = List<CharReading?>.filled(japanese.length, null);
  if (reading.isEmpty) return result;

  var i = 0;
  var r = 0;
  while (i < japanese.length) {
    if (!_isKanjiUnit(japanese.codeUnitAt(i))) {
      // A kana/punctuation anchor must match the reading at this point.
      if (r < reading.length && japanese[i] == reading[r]) {
        r++;
      } else if (r < reading.length && !_isKana(japanese[i])) {
        // punctuation missing from the reading: skip it
      } else {
        return List<CharReading?>.filled(japanese.length, null);
      }
      i++;
      continue;
    }
    var end = i;
    while (end < japanese.length && _isKanjiUnit(japanese.codeUnitAt(end))) {
      end++;
    }
    // The run ends where the next anchor (kana run) begins in the reading.
    var anchorEnd = end;
    while (anchorEnd < japanese.length && _isKana(japanese[anchorEnd])) {
      anchorEnd++;
    }
    final anchor = japanese.substring(end, anchorEnd);
    int stop;
    if (anchor.isEmpty) {
      stop = reading.length;
    } else {
      // Smallest reading span for the run that is followed by the anchor.
      stop = reading.indexOf(anchor, r + (end - i));
      if (stop < 0) {
        return List<CharReading?>.filled(japanese.length, null);
      }
    }
    final run = japanese.substring(i, end);
    final part = reading.substring(r, stop);
    for (var k = i; k < end; k++) {
      result[k] = run.length == 1 ? CharReading(part) : CharReading(part, run);
    }
    r = stop;
    i = end;
  }
  return result;
}

bool _isKana(String ch) {
  final c = ch.codeUnitAt(0);
  return (c >= 0x3041 && c <= 0x30FF);
}
