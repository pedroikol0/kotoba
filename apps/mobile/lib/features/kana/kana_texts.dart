// ignore_for_file: prefer_initializing_formals
/// Short texts written only in kana, for people who have nearly finished the
/// tables: the Japanese, how it sounds and what it says in each language
/// (en, pt, es, zh, hi, ar).
library;

import '../../l10n/locale_controller.dart';

String _pick(List<String> texts) {
  const order = ['en', 'pt', 'es', 'zh', 'hi', 'ar'];
  final i = order.indexOf(KLocale.instance.resolved.languageCode);
  return texts[i < 0 ? 0 : i];
}

class KanaLine {
  const KanaLine(this.japanese, this.romaji, this._meaning);

  final String japanese;
  final String romaji;
  final List<String> _meaning;

  String get meaning => _pick(_meaning);
}

class KanaText {
  const KanaText({
    required this.katakana,
    required List<String> title,
    required this.lines,
  }) : _title = title;

  /// Whether katakana appear in it (the rest is hiragana).
  final bool katakana;
  final List<String> _title;
  final List<KanaLine> lines;

  String get title => _pick(_title);
}

const kanaTexts = <KanaText>[
  KanaText(
    katakana: false,
    title: ["Morning", "De manhã", "Por la mañana", "早晨", "सुबह", "الصباح"],
    lines: [
      KanaLine("あさです。", "asa desu.", [
        "It is morning.",
        "É de manhã.",
        "Es por la mañana.",
        "现在是早上。",
        "सुबह है।",
        "إنه الصباح.",
      ]),
      KanaLine("ねこが ねて います。", "neko ga nete imasu.", [
        "The cat is sleeping.",
        "O gato está dormindo.",
        "El gato está durmiendo.",
        "猫在睡觉。",
        "बिल्ली सो रही है।",
        "القطة نائمة.",
      ]),
      KanaLine("わたしは みずを のみます。", "watashi wa mizu o nomimasu.", [
        "I drink water.",
        "Eu bebo água.",
        "Yo bebo agua.",
        "我喝水。",
        "मैं पानी पीता/पीती हूँ।",
        "أشرب الماء.",
      ]),
    ],
  ),
  KanaText(
    katakana: false,
    title: [
      "What we like",
      "O que gostamos",
      "Lo que nos gusta",
      "喜欢的东西",
      "पसंद",
      "ما نحب",
    ],
    lines: [
      KanaLine("わたしは さかなが すきです。", "watashi wa sakana ga suki desu.", [
        "I like fish.",
        "Eu gosto de peixe.",
        "Me gusta el pescado.",
        "我喜欢鱼。",
        "मुझे मछली पसंद है।",
        "أحب السمك.",
      ]),
      KanaLine("ねこも さかなが すきです。", "neko mo sakana ga suki desu.", [
        "The cat likes fish too.",
        "O gato também gosta de peixe.",
        "Al gato también le gusta el pescado.",
        "猫也喜欢鱼。",
        "बिल्ली को भी मछली पसंद है।",
        "القطة تحب السمك أيضًا.",
      ]),
      KanaLine("いぬは にくが すきです。", "inu wa niku ga suki desu.", [
        "The dog likes meat.",
        "O cachorro gosta de carne.",
        "Al perro le gusta la carne.",
        "狗喜欢肉。",
        "कुत्ते को मांस पसंद है।",
        "الكلب يحب اللحم.",
      ]),
    ],
  ),
  KanaText(
    katakana: false,
    title: ["School", "Escola", "Escuela", "学校", "स्कूल", "المدرسة"],
    lines: [
      KanaLine("あしたは がっこうです。", "ashita wa gakkou desu.", [
        "Tomorrow is a school day.",
        "Amanhã tem aula.",
        "Mañana hay clase.",
        "明天要上学。",
        "कल स्कूल है।",
        "غدًا يوم دراسة.",
      ]),
      KanaLine("ともだちと いきます。", "tomodachi to ikimasu.", [
        "I go with a friend.",
        "Eu vou com um amigo.",
        "Voy con un amigo.",
        "我和朋友一起去。",
        "मैं दोस्त के साथ जाता/जाती हूँ।",
        "أذهب مع صديق.",
      ]),
      KanaLine("ひるごはんは おにぎりです。", "hirugohan wa onigiri desu.", [
        "Lunch is a rice ball.",
        "O almoço é um bolinho de arroz.",
        "El almuerzo es un onigiri.",
        "午饭是饭团。",
        "दोपहर का खाना ओनिगिरी है।",
        "الغداء كرة أرز.",
      ]),
    ],
  ),
  KanaText(
    katakana: false,
    title: ["Rain", "Chuva", "Lluvia", "雨", "बारिश", "المطر"],
    lines: [
      KanaLine("きょうは あめです。", "kyou wa ame desu.", [
        "It is raining today.",
        "Hoje está chovendo.",
        "Hoy llueve.",
        "今天下雨。",
        "आज बारिश हो रही है।",
        "السماء تمطر اليوم.",
      ]),
      KanaLine("かさを もって いきます。", "kasa o motte ikimasu.", [
        "I take an umbrella.",
        "Eu levo um guarda-chuva.",
        "Llevo un paraguas.",
        "我带伞去。",
        "मैं छाता लेकर जाता/जाती हूँ।",
        "آخذ مظلة معي.",
      ]),
      KanaLine("あめの おとが すきです。", "ame no oto ga suki desu.", [
        "I like the sound of rain.",
        "Eu gosto do som da chuva.",
        "Me gusta el sonido de la lluvia.",
        "我喜欢雨声。",
        "मुझे बारिश की आवाज़ पसंद है।",
        "أحب صوت المطر.",
      ]),
    ],
  ),
  KanaText(
    katakana: true,
    title: ["Café", "Cafeteria", "Cafetería", "咖啡店", "कैफ़े", "المقهى"],
    lines: [
      KanaLine("カフェで コーヒーを のみます。", "kafe de kōhī o nomimasu.", [
        "I drink coffee at a café.",
        "Eu tomo café numa cafeteria.",
        "Tomo café en una cafetería.",
        "我在咖啡店喝咖啡。",
        "मैं कैफ़े में कॉफ़ी पीता/पीती हूँ।",
        "أشرب القهوة في مقهى.",
      ]),
      KanaLine("ケーキも たべます。", "kēki mo tabemasu.", [
        "I eat cake too.",
        "Eu também como bolo.",
        "También como pastel.",
        "我也吃蛋糕。",
        "मैं केक भी खाता/खाती हूँ।",
        "وآكل الكعك أيضًا.",
      ]),
    ],
  ),
  KanaText(
    katakana: true,
    title: ["Sports", "Esportes", "Deportes", "运动", "खेल", "الرياضة"],
    lines: [
      KanaLine("ともだちは テニスが すきです。", "tomodachi wa tenisu ga suki desu.", [
        "My friend likes tennis.",
        "Meu amigo gosta de tênis.",
        "A mi amigo le gusta el tenis.",
        "我的朋友喜欢网球。",
        "मेरे दोस्त को टेनिस पसंद है।",
        "صديقي يحب التنس.",
      ]),
      KanaLine("わたしは サッカーが すきです。", "watashi wa sakkā ga suki desu.", [
        "I like soccer.",
        "Eu gosto de futebol.",
        "Me gusta el fútbol.",
        "我喜欢足球。",
        "मुझे फ़ुटबॉल पसंद है।",
        "أحب كرة القدم.",
      ]),
    ],
  ),
  KanaText(
    katakana: true,
    title: [
      "Restaurant",
      "Restaurante",
      "Restaurante",
      "餐厅",
      "रेस्तरां",
      "المطعم",
    ],
    lines: [
      KanaLine("レストランで ハンバーガーを たべます。", "resutoran de hanbāgā o tabemasu.", [
        "I eat a hamburger at the restaurant.",
        "Eu como um hambúrguer no restaurante.",
        "Como una hamburguesa en el restaurante.",
        "我在餐厅吃汉堡。",
        "मैं रेस्तरां में बर्गर खाता/खाती हूँ।",
        "آكل همبرغر في المطعم.",
      ]),
      KanaLine("ジュースも のみます。", "jūsu mo nomimasu.", [
        "I drink juice too.",
        "Eu também bebo suco.",
        "También bebo jugo.",
        "我也喝果汁。",
        "मैं जूस भी पीता/पीती हूँ।",
        "وأشرب العصير أيضًا.",
      ]),
    ],
  ),
];
