/// One everyday word for each hiragana, to hang the sound on: the word, how
/// it is said and what it means in each language (en, pt, es, zh, hi, ar).
library;

import '../../l10n/locale_controller.dart';

class KanaWord {
  const KanaWord(this.japanese, this.romaji, this._meanings);

  final String japanese;
  final String romaji;
  final List<String> _meanings;

  /// The meaning in the language in use, English when it is not covered.
  String get meaning {
    const order = ['en', 'pt', 'es', 'zh', 'hi', 'ar'];
    final i = order.indexOf(KLocale.instance.resolved.languageCode);
    return _meanings[i < 0 ? 0 : i];
  }
}

/// The word for a hiragana, or null for any other character.
KanaWord? wordFor(String hiragana) => _words[hiragana];

const _words = <String, KanaWord>{
  'あ': KanaWord('あめ', 'ame', ['rain', 'chuva', 'lluvia', '雨', 'बारिश', 'مطر']),
  'い': KanaWord('いぬ', 'inu', [
    'dog',
    'cachorro',
    'perro',
    '狗',
    'कुत्ता',
    'كلب',
  ]),
  'う': KanaWord('うみ', 'umi', ['sea', 'mar', 'mar', '海', 'समुद्र', 'بحر']),
  'え': KanaWord('えき', 'eki', [
    'station',
    'estação',
    'estación',
    '车站',
    'स्टेशन',
    'محطة',
  ]),
  'お': KanaWord('おかね', 'okane', [
    'money',
    'dinheiro',
    'dinero',
    '钱',
    'पैसा',
    'مال',
  ]),
  'か': KanaWord('かさ', 'kasa', [
    'umbrella',
    'guarda-chuva',
    'paraguas',
    '伞',
    'छाता',
    'مظلة',
  ]),
  'き': KanaWord('き', 'ki', ['tree', 'árvore', 'árbol', '树', 'पेड़', 'شجرة']),
  'く': KanaWord('くるま', 'kuruma', [
    'car',
    'carro',
    'coche',
    '汽车',
    'कार',
    'سيارة',
  ]),
  'け': KanaWord('けむり', 'kemuri', [
    'smoke',
    'fumaça',
    'humo',
    '烟',
    'धुआँ',
    'دخان',
  ]),
  'こ': KanaWord('こども', 'kodomo', [
    'child',
    'criança',
    'niño',
    '孩子',
    'बच्चा',
    'طفل',
  ]),
  'さ': KanaWord('さかな', 'sakana', ['fish', 'peixe', 'pez', '鱼', 'मछली', 'سمكة']),
  'し': KanaWord('しお', 'shio', ['salt', 'sal', 'sal', '盐', 'नमक', 'ملح']),
  'す': KanaWord('すし', 'sushi', [
    'sushi',
    'sushi',
    'sushi',
    '寿司',
    'सुशी',
    'سوشي',
  ]),
  'せ': KanaWord('せかい', 'sekai', [
    'world',
    'mundo',
    'mundo',
    '世界',
    'दुनिया',
    'عالم',
  ]),
  'そ': KanaWord('そら', 'sora', ['sky', 'céu', 'cielo', '天空', 'आसमान', 'سماء']),
  'た': KanaWord('たまご', 'tamago', ['egg', 'ovo', 'huevo', '鸡蛋', 'अंडा', 'بيضة']),
  'ち': KanaWord('ちず', 'chizu', ['map', 'mapa', 'mapa', '地图', 'नक्शा', 'خريطة']),
  'つ': KanaWord('つき', 'tsuki', ['moon', 'lua', 'luna', '月亮', 'चाँद', 'قمر']),
  'て': KanaWord('てがみ', 'tegami', [
    'letter',
    'carta',
    'carta',
    '信',
    'चिट्ठी',
    'رسالة',
  ]),
  'と': KanaWord('とり', 'tori', [
    'bird',
    'pássaro',
    'pájaro',
    '鸟',
    'चिड़िया',
    'طائر',
  ]),
  'な': KanaWord('なつ', 'natsu', [
    'summer',
    'verão',
    'verano',
    '夏天',
    'गर्मी',
    'صيف',
  ]),
  'に': KanaWord('にく', 'niku', ['meat', 'carne', 'carne', '肉', 'मांस', 'لحم']),
  'ぬ': KanaWord('ぬの', 'nuno', [
    'cloth',
    'tecido',
    'tela',
    '布',
    'कपड़ा',
    'قماش',
  ]),
  'ね': KanaWord('ねこ', 'neko', ['cat', 'gato', 'gato', '猫', 'बिल्ली', 'قطة']),
  'の': KanaWord('のり', 'nori', [
    'seaweed',
    'alga',
    'alga',
    '海苔',
    'समुद्री शैवाल',
    'عشب البحر',
  ]),
  'は': KanaWord('はな', 'hana', ['flower', 'flor', 'flor', '花', 'फूल', 'زهرة']),
  'ひ': KanaWord('ひと', 'hito', [
    'person',
    'pessoa',
    'persona',
    '人',
    'व्यक्ति',
    'شخص',
  ]),
  'ふ': KanaWord('ふね', 'fune', ['boat', 'barco', 'barco', '船', 'नाव', 'سفينة']),
  'へ': KanaWord('へや', 'heya', [
    'room',
    'quarto',
    'habitación',
    '房间',
    'कमरा',
    'غرفة',
  ]),
  'ほ': KanaWord('ほし', 'hoshi', [
    'star',
    'estrela',
    'estrella',
    '星星',
    'तारा',
    'نجمة',
  ]),
  'ま': KanaWord('まど', 'mado', [
    'window',
    'janela',
    'ventana',
    '窗户',
    'खिड़की',
    'نافذة',
  ]),
  'み': KanaWord('みず', 'mizu', ['water', 'água', 'agua', '水', 'पानी', 'ماء']),
  'む': KanaWord('むし', 'mushi', [
    'insect',
    'inseto',
    'insecto',
    '虫子',
    'कीड़ा',
    'حشرة',
  ]),
  'め': KanaWord('めがね', 'megane', [
    'glasses',
    'óculos',
    'gafas',
    '眼镜',
    'चश्मा',
    'نظارات',
  ]),
  'も': KanaWord('もり', 'mori', [
    'forest',
    'floresta',
    'bosque',
    '森林',
    'जंगल',
    'غابة',
  ]),
  'や': KanaWord('やま', 'yama', [
    'mountain',
    'montanha',
    'montaña',
    '山',
    'पहाड़',
    'جبل',
  ]),
  'ゆ': KanaWord('ゆき', 'yuki', ['snow', 'neve', 'nieve', '雪', 'बर्फ़', 'ثلج']),
  'よ': KanaWord('よる', 'yoru', ['night', 'noite', 'noche', '夜晚', 'रात', 'ليل']),
  'ら': KanaWord('らくだ', 'rakuda', [
    'camel',
    'camelo',
    'camello',
    '骆驼',
    'ऊँट',
    'جمل',
  ]),
  'り': KanaWord('りんご', 'ringo', [
    'apple',
    'maçã',
    'manzana',
    '苹果',
    'सेब',
    'تفاحة',
  ]),
  'る': KanaWord('さる', 'saru', [
    'monkey',
    'macaco',
    'mono',
    '猴子',
    'बंदर',
    'قرد',
  ]),
  'れ': KanaWord('れもん', 'remon', [
    'lemon',
    'limão-siciliano',
    'limón',
    '柠檬',
    'नींबू',
    'ليمون',
  ]),
  'ろ': KanaWord('ろうそく', 'rousoku', [
    'candle',
    'vela',
    'vela',
    '蜡烛',
    'मोमबत्ती',
    'شمعة',
  ]),
  'わ': KanaWord('わに', 'wani', [
    'crocodile',
    'crocodilo',
    'cocodrilo',
    '鳄鱼',
    'मगरमच्छ',
    'تمساح',
  ]),
  'を': KanaWord('ほんを よむ', 'hon o yomu', [
    'to read a book',
    'ler um livro',
    'leer un libro',
    '读书',
    'किताब पढ़ना',
    'يقرأ كتابًا',
  ]),
  'ん': KanaWord('ほん', 'hon', ['book', 'livro', 'libro', '书', 'किताब', 'كتاب']),
};

/// The hiragana a katakana (or the hiragana itself) is the same sound as.
String toHiragana(String kana) {
  final c = kana.runes.first;
  return c >= 0x30A1 && c <= 0x30F6 ? String.fromCharCode(c - 0x60) : kana;
}

bool isKatakana(String kana) {
  final c = kana.runes.first;
  return c >= 0x30A1 && c <= 0x30F6;
}

/// The plain kana a marked one is made from, and the mark added to it.
({String base, String mark})? markedFrom(String hiragana) {
  const dakuten = '゛', handakuten = '゜';
  const voiced =
      'がかぎきぐくげけごこざさじしずすぜせぞそだたぢちづつでてどと'
      'ばはびひぶふべへぼほ';
  final i = voiced.indexOf(hiragana);
  if (i >= 0 && i.isEven) {
    return (base: voiced.substring(i + 1, i + 2), mark: dakuten);
  }
  const popped = 'ぱはぴひぷふぺへぽほ';
  final j = popped.indexOf(hiragana);
  if (j >= 0 && j.isEven) {
    return (base: popped.substring(j + 1, j + 2), mark: handakuten);
  }
  return null;
}

/// A short note on how a hiragana is read when that is not obvious.
String? tipFor(String hiragana) => switch (hiragana) {
  'し' => tr.kanaTipShi,
  'ち' => tr.kanaTipChi,
  'つ' => tr.kanaTipTsu,
  'ふ' => tr.kanaTipFu,
  'は' => tr.kanaTipHa,
  'へ' => tr.kanaTipHe,
  'を' => tr.kanaTipWo,
  'ん' => tr.kanaTipN,
  'じ' || 'ぢ' => tr.kanaTipJi,
  'ず' || 'づ' => tr.kanaTipZu,
  _ => null,
};

/// The kanji each kana was drawn from: a picture to hang the shape on.
const _hiraganaOrigin = {
  'あ': '安',
  'い': '以',
  'う': '宇',
  'え': '衣',
  'お': '於',
  'か': '加',
  'き': '幾',
  'く': '久',
  'け': '計',
  'こ': '己',
  'さ': '左',
  'し': '之',
  'す': '寸',
  'せ': '世',
  'そ': '曽',
  'た': '太',
  'ち': '知',
  'つ': '川',
  'て': '天',
  'と': '止',
  'な': '奈',
  'に': '仁',
  'ぬ': '奴',
  'ね': '祢',
  'の': '乃',
  'は': '波',
  'ひ': '比',
  'ふ': '不',
  'へ': '部',
  'ほ': '保',
  'ま': '末',
  'み': '美',
  'む': '武',
  'め': '女',
  'も': '毛',
  'や': '也',
  'ゆ': '由',
  'よ': '与',
  'ら': '良',
  'り': '利',
  'る': '留',
  'れ': '礼',
  'ろ': '呂',
  'わ': '和',
  'を': '遠',
  'ん': '无',
};

const _katakanaOrigin = {
  'ア': '阿',
  'イ': '伊',
  'ウ': '宇',
  'エ': '江',
  'オ': '於',
  'カ': '加',
  'キ': '幾',
  'ク': '久',
  'ケ': '介',
  'コ': '己',
  'サ': '散',
  'シ': '之',
  'ス': '須',
  'セ': '世',
  'ソ': '曽',
  'タ': '多',
  'チ': '千',
  'ツ': '川',
  'テ': '天',
  'ト': '止',
  'ナ': '奈',
  'ニ': '二',
  'ヌ': '奴',
  'ネ': '祢',
  'ノ': '乃',
  'ハ': '八',
  'ヒ': '比',
  'フ': '不',
  'ヘ': '部',
  'ホ': '保',
  'マ': '万',
  'ミ': '三',
  'ム': '牟',
  'メ': '女',
  'モ': '毛',
  'ヤ': '也',
  'ユ': '由',
  'ヨ': '与',
  'ラ': '良',
  'リ': '利',
  'ル': '流',
  'レ': '礼',
  'ロ': '呂',
  'ワ': '和',
  'ヲ': '乎',
  'ン': '尔',
};

/// The kanji [kana] (hiragana or katakana) comes from, if it is one of the
/// basic 46.
String? originOf(String kana) =>
    isKatakana(kana) ? _katakanaOrigin[kana] : _hiraganaOrigin[kana];

/// The guide note that explains what is special about [kana], or null when
/// nothing is. It makes the (!) of the lesson pulse the first time.
String? hintTopicFor(String kana) {
  final hira = toHiragana(kana);
  if (isKatakana(kana) && 'ソンシツノヅ'.contains(kana)) return 'lookalike';
  if (markedFrom(hira) != null) return 'dakuten';
  return switch (hira) {
    'し' || 'ち' || 'つ' || 'ふ' => 'sounds5',
    'は' || 'へ' || 'を' => 'particles',
    'ん' => 'nsound',
    'ら' || 'り' || 'る' || 'れ' || 'ろ' => 'nol',
    _ => null,
  };
}
