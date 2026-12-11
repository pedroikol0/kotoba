import 'package:kotoba_kana/kotoba_kana.dart';
import 'package:test/test.dart';

void main() {
  test('plain hiragana and katakana', () {
    expect(toRomaji('ひ'), 'hi');
    expect(toRomaji('ニチ'), 'nichi');
    expect(toRomaji('ジツ'), 'jitsu');
    expect(toRomaji('にちようび'), 'nichiyoubi');
    expect(toRomaji('つくえ'), 'tsukue');
    expect(toRomaji('ふじさん'), 'fujisan');
  });

  test('KANJIDIC notation', () {
    expect(toRomaji('-び'), 'bi');
    expect(toRomaji('た.る'), 'ta.ru');
    expect(toRomaji('おお.きい'), 'oo.kii');
  });

  test('yoon', () {
    expect(toRomaji('きょう'), 'kyou');
    expect(toRomaji('しゃ'), 'sha');
    expect(toRomaji('ちゅう'), 'chuu');
    expect(toRomaji('じゃ'), 'ja');
    expect(toRomaji('りょこう'), 'ryokou');
    expect(toRomaji('ジョ'), 'jo');
  });

  test('small tsu doubles the consonant', () {
    expect(toRomaji('がっこう'), 'gakkou');
    expect(toRomaji('ざっし'), 'zasshi');
    expect(toRomaji('まっちゃ'), 'matcha');
    expect(toRomaji('ニッポン'), 'nippon');
  });

  test('n before a vowel or y takes an apostrophe', () {
    expect(toRomaji('ほんや'), "hon'ya");
    expect(toRomaji('きんえん'), "kin'en");
    expect(toRomaji('ほん'), 'hon');
    expect(toRomaji('ほんだ'), 'honda');
  });

  test('long vowel mark in katakana', () {
    expect(toRomaji('コーヒー'), 'kōhī');
    expect(toRomaji('シャワー'), 'shawā');
  });

  test('foreign sounds', () {
    expect(toRomaji('ファイル'), 'fairu');
    expect(toRomaji('ティー'), 'tī');
  });

  test('other characters pass through', () {
    expect(toRomaji(''), '');
    expect(toRomaji('abc'), 'abc');
  });
}
