/// What a voice should be given to read [text]. Readings are stored the way
/// dictionaries print them ("にち / ひ", "ひと.つ", "-び"), and the marks are
/// not to be said.
String speakable(String text) => [
  for (final part in text.split('/'))
    if (part.replaceAll(RegExp(r'[.\-]'), '').trim() case final p
        when p.isNotEmpty)
      p,
].join('、');
