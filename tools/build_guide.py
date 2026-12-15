"""Builds apps/mobile/assets/guide/guide.json, the notes behind the (!) button.

Every text is given in the order of LANGS. Run from anywhere:
    python tools/build_guide.py
"""
import json
import pathlib

LANGS = ['en', 'pt', 'es', 'zh', 'hi', 'ar']
TOPICS = []


def texts(values):
    assert len(values) == len(LANGS), values
    return dict(zip(LANGS, values))


def topic(id, section, glyph, title, body, *examples):
    TOPICS.append({
        'id': id,
        'section': section,
        'glyph': glyph,
        'title': texts(title),
        'body': texts(body),
        'examples': [
            {'ja': ja, 'romaji': romaji, 'meaning': texts(meaning)}
            for ja, romaji, meaning in examples
        ],
    })


# ── first steps ──────────────────────────────────────────────────────────

topic('scripts', 'start', '文',
    ['Three ways of writing', 'Três formas de escrever', 'Tres formas de escribir', '三种文字', 'लिखने के तीन तरीके', 'ثلاث طرق للكتابة'],
    ['A Japanese sentence mixes three scripts: hiragana (grammar and native words), katakana (words from abroad) and kanji (characters that carry meaning). Romaji is Japanese in Latin letters, a support for beginners.',
     'Uma frase japonesa mistura três escritas: hiragana (gramática e palavras japonesas), katakana (palavras de fora) e kanji (caracteres que carregam significado). Romaji é o japonês em letras latinas, um apoio para quem começa.',
     'Una frase japonesa mezcla tres escrituras: hiragana (gramática y palabras japonesas), katakana (palabras de fuera) y kanji (caracteres con significado). El romaji es japonés en letras latinas, un apoyo para empezar.',
     '日语句子混合三种文字：平假名（语法和固有词）、片假名（外来语）和汉字（表意）。罗马字是用拉丁字母写的日语，供初学者辅助。',
     'जापानी वाक्य में तीन लिपियाँ मिलती हैं: हिरागाना (व्याकरण और जापानी शब्द), काताकाना (विदेशी शब्द) और कांजी (अर्थ वाले चिह्न)। रोमाजी रोमन अक्षरों में जापानी है, शुरुआत करने वालों का सहारा।',
     'تمزج الجملة اليابانية ثلاث كتابات: الهيراغانا (القواعد والكلمات الأصلية) والكاتاكانا (الكلمات الدخيلة) والكانجي (رموز تحمل معنى). والروماجي يابانية بحروف لاتينية تعين المبتدئ.'],
    ('私はコーヒーを飲みます。', 'watashi wa kōhī o nomimasu',
     ['I drink coffee.', 'Eu tomo café.', 'Yo tomo café.', '我喝咖啡。', 'मैं कॉफ़ी पीता हूँ।', 'أنا أشرب القهوة.']))

topic('kanji', 'start', '漢',
    ['What is a kanji?', 'O que é um kanji?', '¿Qué es un kanji?', '汉字是什么？', 'कांजी क्या है?', 'ما هو الكانجي؟'],
    ['A character borrowed from Chinese that stands for an idea. Some are pictures that grew simpler, and many are built from smaller parts you will start to recognise.',
     'Um caractere que veio do chinês e representa uma ideia. Alguns são desenhos que foram se simplificando, e muitos são montados com partes menores que você vai começar a reconhecer.',
     'Un carácter venido del chino que representa una idea. Algunos son dibujos que se fueron simplificando y muchos se forman con piezas menores que irás reconociendo.',
     '来自中国的文字，表示一个意思。有些由图画简化而来，很多由更小的部件组成，你会慢慢认出它们。',
     'चीनी से आया एक चिह्न जो किसी विचार को दर्शाता है। कुछ चित्रों के सरल रूप हैं, और कई छोटे हिस्सों से बने हैं जिन्हें आप पहचानने लगेंगे।',
     'رمز أصله صيني يدل على فكرة. بعضها صور تبسطت مع الزمن، وكثير منها مركب من أجزاء أصغر ستبدأ بتمييزها.'],
    ('山', 'yama', ['mountain', 'montanha', 'montaña', '山', 'पहाड़', 'جبل']),
    ('川', 'kawa', ['river', 'rio', 'río', '河', 'नदी', 'نهر']),
    ('休', 'yasu(mu)', ['to rest: a person 亻 by a tree 木', 'descansar: uma pessoa 亻 junto a uma árvore 木', 'descansar: una persona 亻 junto a un árbol 木', '休息：人 亻 靠着树 木', 'आराम करना: पेड़ 木 के पास इंसान 亻', 'يستريح: إنسان 亻 عند شجرة 木']))

topic('onkun', 'start', '読',
    ['ON and KUN readings', 'Leituras ON e KUN', 'Lecturas ON y KUN', '音读与训读', 'ON और KUN पठन', 'قراءتا ON و KUN'],
    ['KUN is the Japanese word for the idea, usually used when the kanji is alone. ON came with the character from China and usually appears in words made of two or more kanji. You do not need to memorise the lists: learn the readings through words.',
     'KUN é a palavra japonesa para a ideia, usada em geral quando o kanji está sozinho. ON veio junto com o caractere, da China, e aparece em palavras de dois ou mais kanji. Não precisa decorar as listas: aprenda as leituras pelas palavras.',
     'KUN es la palabra japonesa para la idea, normalmente cuando el kanji va solo. ON llegó con el carácter desde China y suele aparecer en palabras de dos o más kanji. No memorices las listas: aprende las lecturas con palabras.',
     '训读是日语固有的读法，一般用于单独的汉字。音读随汉字从中国传来，多用于两个以上汉字组成的词。不必背读音表，通过单词来记。',
     'KUN उस विचार का जापानी शब्द है, आम तौर पर जब कांजी अकेला हो। ON चीन से चिह्न के साथ आया और दो या अधिक कांजी वाले शब्दों में दिखता है। सूचियाँ रटने की ज़रूरत नहीं: शब्दों से पढ़ना सीखें।',
     'KUN هي الكلمة اليابانية للفكرة، وتستعمل غالبًا حين يأتي الكانجي وحده. أما ON فجاءت مع الرمز من الصين وتظهر في كلمات من رمزين أو أكثر. لا داعي لحفظ القوائم: تعلّم القراءات من خلال الكلمات.'],
    ('人', 'hito (KUN)', ['person', 'pessoa', 'persona', '人', 'व्यक्ति', 'شخص']),
    ('日本人', 'nihonjin (ON)', ['Japanese person', 'pessoa japonesa', 'persona japonesa', '日本人', 'जापानी व्यक्ति', 'ياباني']))

topic('jlpt', 'start', '級',
    ['N5 to N1', 'Do N5 ao N1', 'Del N5 al N1', '从 N5 到 N1', 'N5 से N1 तक', 'من N5 إلى N1'],
    ['The levels of the Japanese-Language Proficiency Test (JLPT). N5 is the first and N1 the most advanced. Kippu organises the kanji by them.',
     'São os níveis do exame de proficiência em japonês (JLPT). O N5 é o primeiro e o N1 o mais avançado. O Kippu organiza os kanji por eles.',
     'Son los niveles del examen de japonés (JLPT). El N5 es el primero y el N1 el más avanzado. Kippu ordena los kanji según ellos.',
     '日语能力考试（JLPT）的级别。N5 最基础，N1 最高。Kippu 按级别安排汉字。',
     'जापानी भाषा दक्षता परीक्षा (JLPT) के स्तर। N5 पहला है और N1 सबसे ऊँचा। Kippu कांजी इन्हीं के अनुसार रखता है।',
     'مستويات اختبار الكفاءة في اليابانية (JLPT). ‏N5 هو الأول وN1 الأعلى. ويرتّب Kippu الكانجي بحسبها.'])

# ── writing and sounds ───────────────────────────────────────────────────

topic('vowels', 'sounds', 'あ',
    ['The five vowels', 'As cinco vogais', 'Las cinco vocales', '五个元音', 'पाँच स्वर', 'الحركات الخمس'],
    ['a, i, u, e, o: short and always the same, much like in Spanish or Italian. Almost every kana is a consonant plus one of them; ん is the one that stands alone.',
     'a, i, u, e, o: curtas e sempre iguais, parecidas com as do português (e e o fechados). Quase todo kana é uma consoante mais uma delas; ん é o único que fica sozinho.',
     'a, i, u, e, o: cortas y siempre iguales, como en español. Casi todos los kana son consonante más vocal; ん va solo.',
     'a、i、u、e、o：短促且发音固定。几乎每个假名都是辅音加元音，只有 ん 单独成音。',
     'a, i, u, e, o: छोटे और हमेशा एक जैसे। लगभग हर काना एक व्यंजन और इनमें से एक स्वर है; ん अकेला खड़ा होता है।',
     'a وi وu وe وo: قصيرة وثابتة النطق. يكاد كل رمز كانا يكون حرفًا ساكنًا مع إحداها، وحده ん ينفرد بنفسه.'],
    ('あいうえお', 'a i u e o', ['the first line of the table', 'a primeira linha da tabela', 'la primera fila de la tabla', '五十音图第一行', 'तालिका की पहली पंक्ति', 'السطر الأول من الجدول']))

topic('dakuten', 'writing', '゛',
    ['The marks ゛ and ゜', 'Os sinais ゛ e ゜', 'Las marcas ゛ y ゜', '浊点 ゛ 与半浊点 ゜', 'चिह्न ゛ और ゜', 'العلامتان ゛ و ゜'],
    ['Two small strokes (dakuten) give the sound a voice: k→g, s→z, t→d, h→b. A small circle (handakuten) turns h into p.',
     'Dois tracinhos (dakuten) "sonorizam" o som: k→g, s→z, t→d, h→b. Uma bolinha (handakuten) transforma h em p.',
     'Dos rayitas (dakuten) sonorizan el sonido: k→g, s→z, t→d, h→b. Un circulito (handakuten) convierte h en p.',
     '两个小点（浊点）使清音变浊：k→g、s→z、t→d、h→b。小圆圈（半浊点）把 h 变成 p。',
     'दो छोटी रेखाएँ (दाकुतेन) ध्वनि को घोष बनाती हैं: k→g, s→z, t→d, h→b। छोटा गोला (हानदाकुतेन) h को p कर देता है।',
     'الشرطتان الصغيرتان (داكوتين) تجهران الصوت: k→g وs→z وt→d وh→b. والدائرة الصغيرة (هانداكوتين) تحوّل h إلى p.'],
    ('か → が', 'ka → ga', ['the same shape, voiced', 'o mesmo desenho, sonorizado', 'la misma forma, sonora', '字形相同，变浊音', 'वही आकार, घोष ध्वनि', 'الشكل نفسه بصوت مجهور']),
    ('は → ば → ぱ', 'ha → ba → pa', ['h, b and p', 'h, b e p', 'h, b y p', 'h、b、p', 'h, b और p', 'h وb وp']))

topic('yoon', 'writing', 'ゃ',
    ['Small ゃ ゅ ょ', 'Os pequenos ゃ ゅ ょ', 'Las pequeñas ゃ ゅ ょ', '小写 ゃ ゅ ょ', 'छोटे ゃ ゅ ょ', 'الرموز الصغيرة ゃ ゅ ょ'],
    ['Written small after a kana of the i column, they fuse into one beat: き + ゃ = きゃ (kya). Full size, they are two beats.',
     'Escritos pequenos depois de um kana da coluna do i, viram uma sílaba só: き + ゃ = きゃ (kya). Em tamanho normal, são duas.',
     'Escritas en pequeño tras un kana de la columna i, se funden en un solo golpe: き + ゃ = きゃ (kya). En tamaño normal son dos.',
     '写在 i 段假名后面的小字与前字合成一拍：き + ゃ = きゃ（kya）。写成大字则是两拍。',
     'i-स्तंभ के काना के बाद छोटे लिखने पर ये एक मात्रा बन जाते हैं: き + ゃ = きゃ (kya)। पूरे आकार में दो मात्राएँ।',
     'إذا كُتبت صغيرة بعد رمز من عمود i اندمجت في وحدة واحدة: き + ゃ = きゃ (kya). وبالحجم الكامل تكون وحدتين.'],
    ('びょういん', 'byōin', ['hospital', 'hospital', 'hospital', '医院', 'अस्पताल', 'مستشفى']),
    ('びよういん', 'biyōin', ['beauty salon', 'salão de beleza', 'salón de belleza', '美容院', 'ब्यूटी सैलून', 'صالون تجميل']))

topic('sokuon', 'writing', 'っ',
    ['The small tsu っ', 'O tsu pequeno っ', 'La tsu pequeña っ', '促音 っ', 'छोटा त्सु っ', 'تسو الصغيرة っ'],
    ['A small っ has no sound of its own: it is a short stop that doubles the next consonant. In romaji it shows as a double letter. In katakana it is ッ.',
     'O っ pequeno não tem som próprio: é uma pequena parada que dobra a consoante seguinte. No romaji aparece como letra repetida. Em katakana é ッ.',
     'La っ pequeña no suena sola: es una breve pausa que dobla la consonante siguiente. En romaji se ve como letra doble. En katakana es ッ.',
     '小写的 っ 本身不发音，表示短暂停顿，使下一个辅音双写。罗马字写成重复字母。片假名写作 ッ。',
     'छोटे っ की अपनी ध्वनि नहीं: यह छोटा ठहराव है जो अगले व्यंजन को दोहरा करता है। रोमाजी में दोहरा अक्षर दिखता है। काताकाना में ッ।',
     'لا صوت لـ っ الصغيرة وحدها: هي وقفة قصيرة تضاعف الحرف التالي، وتظهر في الروماجي حرفًا مكررًا. وفي الكاتاكانا ッ.'],
    ('きて', 'kite', ['come', 'venha', 'ven', '来', 'आओ', 'تعال']),
    ('きって', 'kitte', ['postage stamp', 'selo', 'sello', '邮票', 'डाक टिकट', 'طابع بريد']),
    ('がっこう', 'gakkō', ['school', 'escola', 'escuela', '学校', 'स्कूल', 'مدرسة']))

topic('chouon', 'writing', 'ー',
    ['Long vowels and ー', 'Vogais longas e o ー', 'Vocales largas y la ー', '长音与 ー', 'दीर्घ स्वर और ー', 'الحركات الطويلة وعلامة ー'],
    ['A long vowel lasts two beats and can change the meaning. Katakana marks it with ー. Hiragana adds a vowel: おかあさん, and おう usually sounds as a long o. Romaji shows ō, ū.',
     'A vogal longa dura dois tempos e pode mudar o sentido. No katakana ela é marcada com ー. No hiragana se acrescenta uma vogal: おかあさん; e おう costuma soar como um o longo. No romaji: ō, ū.',
     'La vocal larga dura dos tiempos y puede cambiar el significado. El katakana la marca con ー. El hiragana añade una vocal: おかあさん; おう suele sonar como o larga. En romaji: ō, ū.',
     '长音占两拍，可能改变词义。片假名用 ー 表示，平假名则添加元音：おかあさん；おう 通常读长音 o。罗马字写作 ō、ū。',
     'दीर्घ स्वर दो मात्राओं का होता है और अर्थ बदल सकता है। काताकाना इसे ー से दिखाता है। हिरागाना एक स्वर जोड़ता है: おかあさん, और おう प्रायः लंबा o सुनाई देता है। रोमाजी में ō, ū।',
     'الحركة الطويلة تستغرق وحدتين وقد تغيّر المعنى. تعلّمها الكاتاكانا بـ ー، وتضيف الهيراغانا حركة: おかあさん، وغالبًا تُنطق おう كـ o طويلة. وفي الروماجي ō وū.'],
    ('コーヒー', 'kōhī', ['coffee', 'café', 'café', '咖啡', 'कॉफ़ी', 'قهوة']),
    ('ビル / ビール', 'biru / bīru', ['building / beer', 'prédio / cerveja', 'edificio / cerveza', '大楼 / 啤酒', 'इमारत / बीयर', 'مبنى / جعة']),
    ('おばさん / おばあさん', 'obasan / obāsan', ['aunt / grandmother', 'tia / avó', 'tía / abuela', '阿姨 / 奶奶', 'चाची / दादी', 'عمة / جدة']))

# ── basic grammar ────────────────────────────────────────────────────────

topic('order', 'grammar', '順',
    ['The verb comes last', 'O verbo vem no fim', 'El verbo va al final', '动词放在最后', 'क्रिया अंत में आती है', 'الفعل يأتي أخيرًا'],
    ['The usual order is subject, object, verb. Small particles after each word say what it is doing in the sentence, so the rest can move around. What is obvious is left out, often "I" or "you".',
     'A ordem comum é sujeito, objeto, verbo. Partículas depois de cada palavra dizem a função dela, por isso o resto pode mudar de lugar. O que é óbvio se omite, muitas vezes o "eu" e o "você".',
     'El orden habitual es sujeto, objeto, verbo. Unas partículas tras cada palabra indican su función, así que lo demás puede moverse. Lo obvio se omite, muchas veces «yo» o «tú».',
     '通常语序是主语、宾语、动词。每个词后的助词表明它的作用，所以其他成分可以移动。显而易见的常省略，如“我”“你”。',
     'आम क्रम है कर्ता, कर्म, क्रिया (हिंदी की तरह)। हर शब्द के बाद के कारक-चिह्न उसकी भूमिका बताते हैं। जो स्पष्ट हो, जैसे "मैं" या "आप", उसे छोड़ देते हैं।',
     'الترتيب المعتاد: فاعل ثم مفعول ثم فعل. أدوات صغيرة بعد كل كلمة تبيّن وظيفتها، فيمكن تغيير موضع الباقي. ويُحذف المفهوم، وكثيرًا ما يكون «أنا» أو «أنت».'],
    ('私は本を読みます。', 'watashi wa hon o yomimasu', ['I read a book.', 'Eu leio um livro.', 'Leo un libro.', '我读书。', 'मैं किताब पढ़ता हूँ।', 'أقرأ كتابًا.']))

topic('particles', 'grammar', 'は',
    ['Particles は が を', 'Partículas は が を', 'Partículas は が を', '助词 は が を', 'कारक は が を', 'الأدوات は が を'],
    ['は (read "wa") names the topic: what we are talking about. が points at who or what does or is, often new information. を (read "o") marks the object of the action.',
     'は (lê-se "wa") apresenta o tópico: do que se fala. が aponta quem faz ou é, geralmente uma informação nova. を (lê-se "o") marca o objeto da ação.',
     'は (se lee «wa») presenta el tema: de qué se habla. が señala quién hace o es, a menudo información nueva. を (se lee «o») marca el objeto.',
     'は（读 wa）提示话题。が 指出动作或状态的主体，常为新信息。を（读 o）标记宾语。',
     'は ("wa" पढ़ें) विषय बताता है। が बताता है कि कौन करता या है, अक्सर नई जानकारी। を ("o") क्रिया का कर्म दिखाता है।',
     'は (تُنطق wa) تحدد موضوع الحديث. وが تشير إلى الفاعل، وغالبًا لمعلومة جديدة. وを (تُنطق o) تعلّم المفعول.'],
    ('私はアナです。', 'watashi wa Ana desu', ['I am Ana.', 'Eu sou a Ana.', 'Soy Ana.', '我是安娜。', 'मैं आना हूँ।', 'أنا آنا.']),
    ('雨が降ります。', 'ame ga furimasu', ['It rains.', 'Chove.', 'Llueve.', '下雨。', 'बारिश होती है।', 'تمطر.']),
    ('水を飲みます。', 'mizu o nomimasu', ['I drink water.', 'Bebo água.', 'Bebo agua.', '我喝水。', 'मैं पानी पीता हूँ।', 'أشرب الماء.']))

topic('particles2', 'grammar', 'に',
    ['Particles に で へ の と も か', 'Partículas に で へ の と も か', 'Partículas に で へ の と も か', '助词 に で へ の と も か', 'कारक に で へ の と も か', 'الأدوات に で へ の と も か'],
    ['に: time, place where something is, destination. で: where an action happens, or with what. へ (read "e"): towards. の: of. と: and, with. も: also. か at the end: a question.',
     'に: hora, lugar onde algo está, destino. で: onde a ação acontece, ou com o quê. へ (lê-se "e"): em direção a. の: de (posse). と: e, com. も: também. か no fim: pergunta.',
     'に: hora, lugar donde algo está, destino. で: dónde ocurre la acción, o con qué. へ (se lee «e»): hacia. の: de. と: y, con. も: también. か al final: pregunta.',
     'に：时间、存在的地点、目的地。で：动作发生的地点或手段。へ（读 e）：朝向。の：的。と：和。も：也。句末 か：疑问。',
     'に: समय, जहाँ कुछ है, मंज़िल। で: जहाँ क्रिया होती है, या किससे। へ ("e"): की ओर। の: का। と: और, के साथ। も: भी। अंत में か: प्रश्न।',
     'に: الوقت ومكان الوجود والوجهة. で: مكان الفعل أو وسيلته. へ (تُنطق e): نحو. の: الإضافة. と: و/مع. も: أيضًا. か في الآخر: سؤال.'],
    ('七時に学校へ行きます。', 'shichiji ni gakkō e ikimasu', ['I go to school at seven.', 'Vou à escola às sete.', 'Voy a la escuela a las siete.', '我七点去学校。', 'मैं सात बजे स्कूल जाता हूँ।', 'أذهب إلى المدرسة في السابعة.']),
    ('これは私の本ですか。', 'kore wa watashi no hon desu ka', ['Is this my book?', 'Este é o meu livro?', '¿Este es mi libro?', '这是我的书吗？', 'क्या यह मेरी किताब है?', 'أهذا كتابي؟']))

topic('desu', 'grammar', 'です',
    ['です and ます', 'です e ます', 'です y ます', 'です 与 ます', 'です और ます', 'です و ます'],
    ['The polite style, the safe choice with anyone. です closes a sentence with a noun or adjective ("is"). ます is the ending of verbs.',
     'É o estilo educado, seguro com qualquer pessoa. です fecha frases com substantivo ou adjetivo ("é/está"). ます é a terminação dos verbos.',
     'El estilo cortés, seguro con cualquiera. です cierra frases con sustantivo o adjetivo («es/está»). ます es la terminación de los verbos.',
     '礼貌体，对任何人都适用。です 用于名词或形容词句末（“是”）。ます 是动词词尾。',
     'विनम्र शैली, हर किसी के साथ सुरक्षित। です संज्ञा या विशेषण वाले वाक्य को पूरा करता है ("है")। ます क्रियाओं का अंत है।',
     'الأسلوب المهذب، وهو الآمن مع الجميع. تختم です جملة الاسم أو الصفة (بمعنى «يكون»)، وます نهاية الأفعال.'],
    ('学生です。', 'gakusei desu', ['I am a student.', 'Sou estudante.', 'Soy estudiante.', '我是学生。', 'मैं विद्यार्थी हूँ।', 'أنا طالب.']),
    ('食べます。', 'tabemasu', ['I eat.', 'Eu como.', 'Como.', '我吃。', 'मैं खाता हूँ।', 'آكل.']))

topic('tense', 'grammar', 'た',
    ['Past and negative', 'Passado e negação', 'Pasado y negación', '过去式与否定', 'भूतकाल और नकार', 'الماضي والنفي'],
    ['Swap the ending of ます: ません (not), ました (did), ませんでした (did not). There is no separate future: context tells.',
     'É só trocar o final de ます: ません (não), ました (passado), ませんでした (passado negativo). Não há futuro separado: o contexto diz.',
     'Basta cambiar el final de ます: ません (no), ました (pasado), ませんでした (pasado negativo). No hay futuro aparte: lo dice el contexto.',
     '替换 ます 即可：ません（否定）、ました（过去）、ませんでした（过去否定）。没有单独的将来时，看语境。',
     'बस ます का अंत बदलें: ません (नहीं), ました (किया), ませんでした (नहीं किया)। अलग भविष्यकाल नहीं: संदर्भ बताता है।',
     'بدّل نهاية ます فقط: ません (نفي)، ました (ماض)، ませんでした (ماض منفي). ولا صيغة مستقلة للمستقبل، فالسياق يبيّنه.'],
    ('行きません', 'ikimasen', ['I do not go', 'não vou', 'no voy', '不去', 'नहीं जाता', 'لا أذهب']),
    ('行きました', 'ikimashita', ['I went', 'fui', 'fui', '去了', 'गया', 'ذهبت']),
    ('行きませんでした', 'ikimasen deshita', ['I did not go', 'não fui', 'no fui', '没去', 'नहीं गया', 'لم أذهب']))

topic('adjectives', 'grammar', '高',
    ['Two kinds of adjective', 'Dois tipos de adjetivo', 'Dos tipos de adjetivo', '两类形容词', 'दो तरह के विशेषण', 'نوعان من الصفات'],
    ['い-adjectives end in い and change themselves: 高い → 高くない (not high), 高かった (was high). な-adjectives take な before a noun and otherwise behave like nouns.',
     'Os adjetivos em い mudam a própria terminação: 高い → 高くない (não é caro), 高かった (era caro). Os adjetivos em な levam な antes do substantivo e no resto se comportam como substantivos.',
     'Los adjetivos en い cambian su final: 高い → 高くない (no es caro), 高かった (era caro). Los de な llevan な ante el sustantivo y por lo demás funcionan como sustantivos.',
     'い形容词自身变化：高い → 高くない（不贵）、高かった（过去很贵）。な形容词修饰名词时加 な，其余像名词。',
     'い-विशेषण खुद बदलते हैं: 高い → 高くない (महँगा नहीं), 高かった (महँगा था)। な-विशेषण संज्ञा से पहले な लेते हैं, बाकी संज्ञा जैसे।',
     'صفات い تتغير نهايتها: 高い ← 高くない (ليس غاليًا)، 高かった (كان غاليًا). وصفات な تأخذ な قبل الاسم وتعامل فيما عدا ذلك معاملة الأسماء.'],
    ('高い本', 'takai hon', ['an expensive book', 'um livro caro', 'un libro caro', '贵的书', 'महँगी किताब', 'كتاب غالٍ']),
    ('静かな町', 'shizuka na machi', ['a quiet town', 'uma cidade tranquila', 'un pueblo tranquilo', '安静的城镇', 'शांत शहर', 'بلدة هادئة']))

topic('kosoado', 'grammar', 'こ',
    ['This, that, over there', 'Este, esse, aquele', 'Este, ese, aquel', '这、那、那边', 'यह, वह, वहाँ वाला', 'هذا وذاك وذلك'],
    ['こ is near me, そ near you, あ far from both, ど asks which. The same four openings give これ (this one), ここ (here), この (this …).',
     'こ é perto de mim, そ perto de você, あ longe dos dois, ど pergunta qual. Os mesmos quatro começos formam これ (isto), ここ (aqui), この (este …).',
     'こ es cerca de mí, そ cerca de ti, あ lejos de ambos, ど pregunta cuál. Los mismos cuatro forman これ (esto), ここ (aquí), この (este …).',
     'こ 近称（靠近我），そ 中称（靠近你），あ 远称，ど 疑问。由此组成 これ（这个）、ここ（这里）、この（这……）。',
     'こ मेरे पास, そ आपके पास, あ दोनों से दूर, ど कौन-सा पूछता है। इन्हीं से これ (यह), ここ (यहाँ), この (यह …) बनते हैं।',
     'こ قريب مني، そ قريب منك، あ بعيد عنا معًا، وど للسؤال. ومنها これ (هذا) وここ (هنا) وこの (هذا الـ…).'],
    ('これは何ですか。', 'kore wa nan desu ka', ['What is this?', 'O que é isto?', '¿Qué es esto?', '这是什么？', 'यह क्या है?', 'ما هذا؟']),
    ('駅はどこですか。', 'eki wa doko desu ka', ['Where is the station?', 'Onde fica a estação?', '¿Dónde está la estación?', '车站在哪里？', 'स्टेशन कहाँ है?', 'أين المحطة؟']))

topic('counters', 'grammar', '数',
    ['Counting things', 'Como contar coisas', 'Cómo contar cosas', '量词', 'चीज़ें गिनना', 'عدّ الأشياء'],
    ['Numbers usually take a counter for the kind of thing: 枚 flat things, 本 long ones, 人 people, つ almost anything (1 to 10). Some sounds change.',
     'Os números costumam levar um contador conforme a coisa: 枚 para planas, 本 para compridas, 人 para pessoas, つ para quase tudo (de 1 a 10). Alguns sons mudam.',
     'Los números suelen llevar un contador según la cosa: 枚 planas, 本 alargadas, 人 personas, つ casi todo (del 1 al 10). Algunos sonidos cambian.',
     '数数时通常加量词：枚（扁平物）、本（细长物）、人（人）、つ（几乎万能，1 到 10）。有些读音会变。',
     'संख्या के साथ चीज़ के अनुसार गणक लगता है: 枚 चपटी, 本 लंबी, 人 लोग, つ लगभग सब (1 से 10)। कुछ ध्वनियाँ बदलती हैं।',
     'تأخذ الأعداد عادة أداة عدّ بحسب الشيء: 枚 للمسطحات، 本 للطويلة، 人 للأشخاص، つ لكل شيء تقريبًا (١–١٠). وتتغير بعض الأصوات.'],
    ('一つ、二つ、三つ', 'hitotsu, futatsu, mittsu', ['one, two, three things', 'uma, duas, três coisas', 'una, dos, tres cosas', '一个、两个、三个', 'एक, दो, तीन चीज़ें', 'شيء، شيئان، ثلاثة']),
    ('一本、三本', 'ippon, sanbon', ['one, three long things', 'um, três objetos compridos', 'uno, tres objetos largos', '一根、三根', 'एक, तीन लंबी चीज़ें', 'واحد وثلاثة من الأشياء الطويلة']))

# ── going further ────────────────────────────────────────────────────────

topic('teform', 'advanced', 'て',
    ['The て form', 'A forma て', 'La forma て', 'て形', 'て रूप', 'صيغة て'],
    ['It links actions and builds many patterns: て ください (please do), て います (is doing, or a state), て もいいです (may). The ending depends on the verb group.',
     'Liga ações e monta muitas construções: て ください (por favor, faça), て います (está fazendo, ou um estado), て もいいです (pode). A terminação depende do grupo do verbo.',
     'Une acciones y forma muchas estructuras: て ください (haz, por favor), て います (está haciendo, o un estado), て もいいです (se puede). La terminación depende del grupo verbal.',
     '连接动作并构成许多句型：てください（请）、ています（正在或状态）、てもいいです（可以）。词尾随动词类别变化。',
     'यह क्रियाओं को जोड़ता है और कई ढाँचे बनाता है: て ください (कृपया करें), て います (कर रहा है), て もいいです (कर सकते हैं)। अंत क्रिया-समूह पर निर्भर है।',
     'تربط الأفعال وتبني تراكيب كثيرة: て ください (من فضلك افعل)، て います (يفعل الآن أو حالة)، て もいいです (يجوز). وتختلف النهاية بحسب فئة الفعل.'],
    ('見てください。', 'mite kudasai', ['Please look.', 'Olhe, por favor.', 'Mira, por favor.', '请看。', 'कृपया देखिए।', 'انظر من فضلك.']),
    ('本を読んでいます。', 'hon o yonde imasu', ['I am reading a book.', 'Estou lendo um livro.', 'Estoy leyendo un libro.', '我正在看书。', 'मैं किताब पढ़ रहा हूँ।', 'أنا أقرأ كتابًا.']))

topic('plain', 'advanced', '友',
    ['Plain form', 'Forma simples (informal)', 'Forma simple (informal)', '简体（普通形）', 'सादा रूप', 'الصيغة البسيطة'],
    ['Used with friends and family, and inside longer sentences. です becomes だ, ます verbs return to the dictionary form, ない negates and た marks the past.',
     'Usada com amigos e família, e dentro de frases maiores. です vira だ, os verbos com ます voltam à forma do dicionário, ない nega e た marca o passado.',
     'Se usa con amigos y familia, y dentro de frases largas. です pasa a だ, los verbos con ます vuelven a la forma de diccionario, ない niega y た marca el pasado.',
     '用于朋友家人之间，也用在长句内部。です 变 だ，ます 形回到辞书形，ない 表否定，た 表过去。',
     'दोस्तों-परिवार में और लंबे वाक्यों के भीतर। です की जगह だ, क्रिया शब्दकोश रूप में, ない नकार और た भूतकाल।',
     'تُستعمل مع الأصدقاء والأهل وداخل الجمل الطويلة. تصير です إلى だ، وتعود الأفعال إلى صيغة المعجم، وない للنفي وた للماضي.'],
    ('行く / 行かない / 行った', 'iku / ikanai / itta', ['go / do not go / went', 'ir / não vou / fui', 'ir / no voy / fui', '去 / 不去 / 去了', 'जाना / नहीं जाता / गया', 'أذهب / لا أذهب / ذهبت']))

topic('conditions', 'advanced', 'ら',
    ['Wanting and "if"', 'Querer e "se"', 'Querer y «si»', '愿望与条件', 'चाह और "अगर"', 'الرغبة والشرط'],
    ['たい on a verb stem says "want to". たら says "if" or "when"; と, ば and なら are other conditionals, each with its own shade.',
     'たい junto ao radical do verbo diz "quero fazer". たら diz "se" ou "quando"; と, ば e なら são outros condicionais, cada um com seu matiz.',
     'たい con la raíz del verbo dice «quiero». たら es «si» o «cuando»; と, ば y なら son otros condicionales, cada uno con su matiz.',
     '动词连用形加 たい 表示“想”。たら 表示“如果/当”；と、ば、なら 是其他条件表达，各有语感。',
     'क्रिया-धातु पर たい "करना चाहता हूँ" कहता है। たら "अगर/जब"; と, ば और なら भी शर्त बताते हैं, अपने-अपने भाव के साथ।',
     'たい مع جذر الفعل تعني «أريد أن». وたら تعني «إذا/حين»، وと وば وなら صيغ شرط أخرى لكل منها ظلالها.'],
    ('日本へ行きたいです。', 'nihon e ikitai desu', ['I want to go to Japan.', 'Quero ir ao Japão.', 'Quiero ir a Japón.', '我想去日本。', 'मैं जापान जाना चाहता हूँ।', 'أريد الذهاب إلى اليابان.']),
    ('雨だったら、行きません。', 'ame dattara, ikimasen', ['If it rains, I will not go.', 'Se chover, não vou.', 'Si llueve, no voy.', '如果下雨，我就不去。', 'अगर बारिश हुई तो नहीं जाऊँगा।', 'إن أمطرت فلن أذهب.']))

topic('keigo', 'advanced', '敬',
    ['Keigo: polite speech', 'Keigo: linguagem de respeito', 'Keigo: lenguaje de respeto', '敬语', 'केइगो: आदर की भाषा', 'كيغو: لغة الاحترام'],
    ['Beyond です and ます there are respectful forms (to raise the other person) and humble ones (to lower oneself), common in shops and at work. Recognise them first, use them later.',
     'Além de です e ます há formas de respeito (que elevam o outro) e de humildade (que rebaixam quem fala), comuns em lojas e no trabalho. Primeiro reconheça, depois use.',
     'Además de です y ます hay formas de respeto (que elevan al otro) y de humildad (que rebajan al hablante), comunes en tiendas y en el trabajo. Primero reconócelas, después úsalas.',
     '除 です、ます 外，还有尊敬语（抬高对方）和谦让语（放低自己），常见于商店和职场。先能听懂，再学着用。',
     'です और ます से आगे आदर रूप (दूसरे को ऊँचा) और विनम्र रूप (खुद को नीचा) होते हैं, दुकानों और दफ़्तर में आम। पहले पहचानें, बाद में बोलें।',
     'بعد です وます صيغ توقير (ترفع المخاطَب) وصيغ تواضع (تخفض المتكلم)، شائعة في المتاجر والعمل. تعرّف عليها أولًا ثم استعملها.'],
    ('いらっしゃいませ。', 'irasshaimase', ['Welcome (to a shop).', 'Seja bem-vindo (numa loja).', 'Bienvenido (en una tienda).', '欢迎光临。', 'पधारिए (दुकान में)।', 'أهلًا بكم (في متجر).']),
    ('よろしくお願いします。', 'yoroshiku onegai shimasu', ['Pleased to work with you.', 'Prazer; conto com você.', 'Encantado; cuento contigo.', '请多关照。', 'आपसे मिलकर खुशी; सहयोग रखिएगा।', 'سررت بلقائك، وأعوّل عليك.']))

# ── history of the language ──────────────────────────────────────────────

topic('origin', 'history', '古',
    ['Where Japanese comes from', 'De onde vem o japonês', 'De dónde viene el japonés', '日语从哪里来', 'जापानी कहाँ से आई', 'من أين جاءت اليابانية'],
    ['Japanese belongs to a small family of its own, together with the languages of the Ryukyu islands (Okinawa). No link to any other family has been proven. For a long time it was only spoken: there was no Japanese writing.',
     'O japonês forma uma família pequena, junto com as línguas das ilhas Ryukyu (Okinawa). Nenhum parentesco com outra família foi comprovado. Por muito tempo ele foi só falado: não existia escrita japonesa.',
     'El japonés forma una familia pequeña junto con las lenguas de las islas Ryukyu (Okinawa). No se ha demostrado parentesco con ninguna otra. Durante mucho tiempo solo se habló: no había escritura japonesa.',
     '日语和琉球群岛（冲绳）的语言同属一个小语系。它与其他语系的亲缘关系至今没有定论。很长一段时间里日语只有口语，没有自己的文字。',
     'जापानी अपना एक छोटा भाषा-परिवार है, रयूक्यू द्वीपों (ओकिनावा) की भाषाओं के साथ। किसी और परिवार से रिश्ता साबित नहीं हुआ। लंबे समय तक यह सिर्फ़ बोली जाती थी: कोई जापानी लिपि नहीं थी।',
     'تنتمي اليابانية إلى أسرة لغوية صغيرة مع لغات جزر ريوكيو (أوكيناوا). ولم تثبت صلتها بأي أسرة أخرى. وظلت زمنًا طويلًا لغة منطوقة فقط بلا كتابة.'],
    ('日本語', 'nihongo', ['the Japanese language', 'a língua japonesa', 'el idioma japonés', '日语', 'जापानी भाषा', 'اللغة اليابانية']))

topic('arrival', 'history', '万',
    ['Chinese characters arrive', 'Os caracteres chineses chegam', 'Llegan los caracteres chinos', '汉字传入', 'चीनी चिह्नों का आगमन', 'وصول الرموز الصينية'],
    ['Around the 5th century, Chinese writing came by way of Korea and China. The Japanese used characters for their meaning, and some only for their sound. The Man’yōshū, a great poetry collection of the 8th century, is written that way.',
     'Por volta do século V, a escrita chinesa chegou através da Coreia e da China. Os japoneses usavam os caracteres pelo significado, e alguns só pelo som. O Man’yōshū, grande coletânea de poemas do século VIII, é escrito assim.',
     'Hacia el siglo V la escritura china llegó a través de Corea y China. Los japoneses usaban los caracteres por su significado, y algunos solo por su sonido. El Man’yōshū, gran antología del siglo VIII, está escrito así.',
     '大约 5 世纪，汉字经朝鲜半岛和中国传入。日本人有时用汉字表意，有时只借其读音。8 世纪的诗歌总集《万叶集》就是这样写成的。',
     'लगभग पाँचवीं सदी में चीनी लिपि कोरिया और चीन के रास्ते पहुँची। जापानी चिह्नों को अर्थ के लिए, और कुछ को सिर्फ़ ध्वनि के लिए बरतते थे। आठवीं सदी का काव्य-संग्रह मान्योशू इसी तरह लिखा गया है।',
     'نحو القرن الخامس وصلت الكتابة الصينية عبر كوريا والصين. استعمل اليابانيون الرموز لمعناها، وبعضها لصوتها فقط. وهكذا كُتبت «مانيوشو»، المختارات الشعرية الكبرى من القرن الثامن.'],
    ('万葉集', 'man’yōshū', ['Collection of Ten Thousand Leaves', 'Coletânea das Dez Mil Folhas', 'Colección de las Diez Mil Hojas', '万叶集', 'दस हज़ार पत्तों का संग्रह', 'ديوان العشرة آلاف ورقة']))

topic('kanabirth', 'history', '仮',
    ['The birth of kana', 'O nascimento dos kana', 'El nacimiento de los kana', '假名的诞生', 'काना का जन्म', 'ولادة الكانا'],
    ['Around the 9th century, simpler signs grew out of kanji. Hiragana came from whole characters written fast and flowing; katakana from a piece of a character, used by monks to annotate texts. In the 11th century The Tale of Genji, by the court lady Murasaki Shikibu, was written mostly in kana.',
     'Por volta do século IX, sinais mais simples nasceram dos kanji. O hiragana veio do caractere inteiro escrito depressa, em cursivo; o katakana, de um pedaço do caractere, usado por monges para anotar textos. No século XI, O Conto de Genji, da dama da corte Murasaki Shikibu, foi escrito quase todo em kana.',
     'Hacia el siglo IX nacieron de los kanji unos signos más simples. El hiragana surgió del carácter entero escrito deprisa, en cursiva; el katakana, de un trozo del carácter, usado por monjes para anotar textos. En el siglo XI La historia de Genji, de la dama Murasaki Shikibu, se escribió sobre todo en kana.',
     '大约 9 世纪，从汉字中产生了更简单的符号。平假名来自整个汉字的草书，片假名取自汉字的一部分，僧人用它给经文作注。11 世纪女官紫式部的《源氏物语》大部分用假名写成。',
     'लगभग नौवीं सदी में कांजी से सरल चिह्न निकले। हिरागाना पूरे चिह्न की तेज़, घसीट लिखावट से बना; काताकाना चिह्न के एक टुकड़े से, जिससे भिक्षु पाठ पर टिप्पणी लिखते थे। ग्यारहवीं सदी में दरबारी महिला मुरासाकी शिकिबु की "गेंजी की कथा" ज़्यादातर काना में लिखी गई।',
     'نحو القرن التاسع نشأت من الكانجي علامات أبسط: الهيراغانا من الرمز كاملًا مكتوبًا بخط سريع متصل، والكاتاكانا من جزء من الرمز استعمله الرهبان للتعليق على النصوص. وفي القرن الحادي عشر كُتبت «حكاية غنجي» لسيدة البلاط موراساكي شيكيبو بالكانا في معظمها.'],
    ('安 → あ', 'a', ['the whole character, made flowing', 'o caractere inteiro, em cursivo', 'el carácter entero, en cursiva', '整字草书化', 'पूरा चिह्न, घसीट रूप में', 'الرمز كاملًا بخط متصل']),
    ('阿 → ア', 'a', ['only the left part of the character', 'só a parte esquerda do caractere', 'solo la parte izquierda del carácter', '只取左边偏旁', 'चिह्न का केवल बायाँ हिस्सा', 'الجزء الأيسر من الرمز فقط']))

topic('modern', 'history', '今',
    ['The Japanese of today', 'O japonês de hoje', 'El japonés de hoy', '现代日语', 'आज की जापानी', 'يابانية اليوم'],
    ['From 1868, in the Meiji era, the country opened up: western words poured in and new ones were built with kanji. Writing moved closer to speech, and after 1945 spelling was reformed. Schools today teach a list of 2,136 everyday kanji, the jōyō kanji.',
     'A partir de 1868, na era Meiji, o país se abriu: palavras do Ocidente chegaram em massa e outras foram criadas com kanji. A escrita se aproximou da fala e, depois de 1945, a ortografia foi reformada. Hoje as escolas ensinam uma lista de 2.136 kanji de uso comum, os jōyō kanji.',
     'Desde 1868, en la era Meiji, el país se abrió: llegaron en masa palabras de Occidente y se crearon otras con kanji. La escritura se acercó al habla y después de 1945 se reformó la ortografía. Hoy la escuela enseña una lista de 2136 kanji de uso común, los jōyō kanji.',
     '1868 年明治维新以后，国家开放，大量西方词汇传入，也用汉字造了许多新词。书面语逐渐接近口语，1945 年以后又改革了假名拼写。如今学校教授 2136 个常用汉字。',
     '1868 से, मेइजी युग में, देश खुला: पश्चिमी शब्दों की बाढ़ आई और कांजी से नए शब्द बने। लिखाई बोली के करीब आई और 1945 के बाद वर्तनी सुधारी गई। आज स्कूल 2136 आम कांजी (जोयो कांजी) सिखाते हैं।',
     'منذ 1868، في عهد ميجي، انفتحت البلاد فتدفقت كلمات الغرب وصيغت أخرى بالكانجي. واقتربت الكتابة من الكلام، وبعد 1945 أُصلح الإملاء. وتدرّس المدارس اليوم قائمة من 2136 رمزًا شائعًا تسمى «جويو كانجي».'],
    ('電話', 'denwa', ['telephone: "electric talk"', 'telefone: "conversa elétrica"', 'teléfono: «habla eléctrica»', '电话', 'टेलीफ़ोन: "बिजली की बात"', 'هاتف: «حديث كهربائي»']),
    ('科学', 'kagaku', ['science', 'ciência', 'ciencia', '科学', 'विज्ञान', 'علم']))

# ── pronunciation ────────────────────────────────────────────────────────

topic('mora', 'sounds', '拍',
    ['One kana, one beat', 'Um kana, um tempo', 'Un kana, un tiempo', '一个假名一拍', 'एक काना, एक मात्रा', 'رمز واحد، وحدة واحدة'],
    ['Japanese rhythm is counted in beats, all about the same length. ん, the small っ and a long vowel each take a whole beat of their own. Say them evenly, like a metronome.',
     'O ritmo do japonês se conta em tempos, todos com mais ou menos a mesma duração. O ん, o っ pequeno e a vogal longa ocupam cada um um tempo inteiro. Fale de forma regular, como um metrônomo.',
     'El ritmo japonés se cuenta en tiempos de duración muy parecida. ん, la っ pequeña y la vocal larga ocupan cada uno un tiempo entero. Pronúncialos con regularidad, como un metrónomo.',
     '日语的节奏按“拍”计算，每拍长度大致相同。拨音 ん、促音 っ 和长音各占一整拍。要像节拍器一样均匀地读。',
     'जापानी की लय मात्राओं में गिनी जाती है, सब लगभग बराबर। ん, छोटा っ और दीर्घ स्वर, हर एक पूरी मात्रा लेता है। इन्हें मेट्रोनोम की तरह एक-सी गति से बोलें।',
     'يُعدّ إيقاع اليابانية بوحدات متقاربة الطول. تأخذ ん وっ الصغيرة والحركة الطويلة كل منها وحدة كاملة. انطقها بانتظام كأنها مضبوطة على إيقاع.'],
    ('に・ほ・ん', 'ni-ho-n', ['three beats', 'três tempos', 'tres tiempos', '三拍', 'तीन मात्राएँ', 'ثلاث وحدات']),
    ('が・っ・こ・う', 'ga-k-ko-u', ['four beats: school', 'quatro tempos: escola', 'cuatro tiempos: escuela', '四拍：学校', 'चार मात्राएँ: स्कूल', 'أربع وحدات: مدرسة']))

topic('nol', 'sounds', 'ら',
    ['There is no L', 'Não existe "la li lu le lo"', 'No existe «la li lu le lo»', '没有 L 音', 'यहाँ "ल" नहीं है', 'لا توجد لام'],
    ['Japanese has no separate L. ら り る れ ろ are written ra ri ru re ro and sound like one quick tap of the tongue, between R and L, as in the "r" of Spanish "pero". So foreign L and R both end up in this same line: "rice" and "lice" sound alike.',
     'O japonês não tem um L separado. ら り る れ ろ se escrevem ra ri ru re ro e soam como um toque rápido da língua, entre o R e o L, parecido com o "r" de "caro". Por isso o L e o R de palavras estrangeiras caem na mesma linha: "Lima" e "rima" ficam iguais.',
     'El japonés no tiene una L aparte. ら り る れ ろ se escriben ra ri ru re ro y suenan como un toque rápido de la lengua, entre R y L, como la «r» de «pero». Por eso la L y la R extranjeras acaban en la misma fila: «lima» y «rima» suenan igual.',
     '日语没有单独的 L。ら り る れ ろ 写作 ra ri ru re ro，发音是舌尖轻轻一弹，介于 R 和 L 之间。所以外语里的 L 和 R 都归到这一行：rice 和 lice 听起来一样。',
     'जापानी में अलग "ल" नहीं है। ら り る れ ろ को ra ri ru re ro लिखते हैं और जीभ की एक हल्की थपकी से बोलते हैं, "र" और "ल" के बीच। इसलिए विदेशी "ल" और "र" दोनों इसी पंक्ति में आते हैं।',
     'ليس في اليابانية لام مستقلة. تُكتب ら り る れ ろ بالروماجي ra ri ru re ro وتُنطق بنقرة سريعة من اللسان بين الراء واللام. لذلك تقع اللام والراء الأجنبيتان في السطر نفسه.'],
    ('ラーメン', 'rāmen', ['ramen', 'lámen', 'ramen', '拉面', 'रामेन', 'رامن']),
    ('レモン', 'remon', ['lemon', 'limão-siciliano', 'limón', '柠檬', 'नींबू', 'ليمون']),
    ('ロンドン', 'Rondon', ['London', 'Londres', 'Londres', '伦敦', 'लंदन', 'لندن']))

topic('sounds5', 'sounds', 'し',
    ['shi, chi, tsu, fu', 'shi, chi, tsu, fu', 'shi, chi, tsu, fu', 'shi、chi、tsu、fu', 'shi, chi, tsu, fu', 'shi وchi وtsu وfu'],
    ['A few boxes of the table break the pattern. し is "shi" (as in "she"), ち is "chi" (as in "cheese"), つ is "tsu" (the end of "cats"), and ふ is a soft "fu" blown between the lips, without the teeth.',
     'Algumas casas da tabela quebram o padrão. し é "shi" (como o "x" de "xícara"), ち é "chi" (como "tch" em "tchau"), つ é "tsu" (como em "tsunami"), e ふ é um "fu" suave, soprado entre os lábios, sem encostar os dentes.',
     'Algunas casillas de la tabla rompen el patrón. し es «shi» (como «sh» inglesa), ち es «chi» (como en «chico»), つ es «tsu» (como en «tsunami») y ふ es un «fu» suave, soplado entre los labios, sin los dientes.',
     '五十音图里有几个例外：し 读 shi（近似“西”），ち 读 chi（近似“七”），つ 读 tsu（近似“刺”），ふ 是双唇轻吹的 fu，上齿不碰下唇。',
     'तालिका के कुछ खाने ढर्रा तोड़ते हैं। し "शि" है, ち "चि", つ "त्सु" (जैसे "त्सुनामी"), और ふ होंठों के बीच से फूँका हल्का "फ़ु", बिना दाँत लगाए।',
     'بعض خانات الجدول تخرج عن النمط: し تُنطق «شي»، وち «تشي»، وつ «تسو» (كما في «تسونامي»)، وふ «فو» خفيفة تُنفخ من بين الشفتين دون الأسنان.'],
    ('すし', 'sushi', ['sushi', 'sushi', 'sushi', '寿司', 'सुशी', 'سوشي']),
    ('つなみ', 'tsunami', ['tsunami', 'tsunami', 'tsunami', '海啸', 'सुनामी', 'تسونامي']),
    ('ふじさん', 'Fujisan', ['Mount Fuji', 'monte Fuji', 'monte Fuji', '富士山', 'फ़ूजी पर्वत', 'جبل فوجي']))

topic('devoicing', 'sounds', 'す',
    ['Vowels that whisper', 'Vogais que somem', 'Vocales que se apagan', '清化的元音', 'फुसफुसाते स्वर', 'حركات تُهمس'],
    ['In Tokyo speech, i and u often go almost silent between sounds like k, s and t, or at the end of a sentence. です sounds like "dess", すき like "ski". The beat is still there.',
     'Na fala de Tóquio, o i e o u muitas vezes quase somem entre sons como k, s e t, ou no fim da frase. です soa "dess", すき soa "ski". O tempo da vogal continua lá.',
     'En el habla de Tokio, la i y la u suelen quedar casi mudas entre sonidos como k, s y t, o al final de la frase. です suena «dess», すき suena «ski». El tiempo sigue ahí.',
     '在东京话里，i 和 u 在 k、s、t 等清辅音之间或句尾常常几乎听不见：です 听起来像“dess”，すき 像“ski”。但这一拍依然存在。',
     'टोक्यो की बोली में i और u अक्सर k, s, t जैसी ध्वनियों के बीच या वाक्य के अंत में लगभग गायब हो जाते हैं। です "देस्" और すき "स्की" सुनाई देता है। मात्रा फिर भी रहती है।',
     'في لهجة طوكيو تكاد i وu لا تُسمعان بين أصوات مثل k وs وt أو في آخر الجملة: です تُسمع «ديس»، وすき «سكي». لكن الوحدة الزمنية تبقى.'],
    ('好きです。', 'suki desu', ['I like it.', 'Eu gosto.', 'Me gusta.', '我喜欢。', 'मुझे पसंद है।', 'يعجبني.']))

topic('pitch', 'sounds', '箸',
    ['High and low', 'Alto e baixo', 'Alto y bajo', '高低音调', 'ऊँचा और नीचा सुर', 'العلو والانخفاض'],
    ['Instead of one strong syllable, Japanese words have a melody of high and low pitch. It can tell words apart. It changes from region to region, so listen and imitate: people understand you even when it is not perfect.',
     'Em vez de uma sílaba forte (tônica), as palavras japonesas têm uma melodia de tons altos e baixos, que pode diferenciar palavras. Muda de região para região, então ouça e imite: entendem você mesmo sem sair perfeito.',
     'En vez de una sílaba fuerte, las palabras japonesas tienen una melodía de tonos altos y bajos, que puede distinguir palabras. Cambia según la región, así que escucha e imita: te entienden aunque no salga perfecto.',
     '日语单词靠高低音调，而不是重音强弱，音调有时能区别词义。各地读法不同，多听多模仿即可：不完美别人也听得懂。',
     'एक ज़ोरदार अक्षर की जगह जापानी शब्दों में ऊँचे-नीचे सुर की धुन होती है, जो शब्दों में फ़र्क कर सकती है। यह इलाके से बदलती है, तो सुनें और दोहराएँ: पूरी तरह सही न हो तब भी लोग समझते हैं।',
     'بدل المقطع المشدَّد، للكلمات اليابانية لحن من علو وانخفاض قد يميّز بين كلمتين. ويختلف من منطقة لأخرى، فاستمع وقلّد: سيفهمك الناس ولو لم يكن مثاليًا.'],
    ('雨 / 飴', 'áme / amé', ['rain / candy (Tokyo)', 'chuva / bala (em Tóquio)', 'lluvia / caramelo (en Tokio)', '雨 / 糖（东京音）', 'बारिश / टॉफ़ी (टोक्यो)', 'مطر / حلوى (طوكيو)']),
    ('箸 / 橋', 'háshi / hashí', ['chopsticks / bridge (Tokyo)', 'hashi / ponte (em Tóquio)', 'palillos / puente (en Tokio)', '筷子 / 桥（东京音）', 'चॉपस्टिक / पुल (टोक्यो)', 'عيدان الأكل / جسر (طوكيو)']))

topic('nsound', 'sounds', 'ん',
    ['The shape-shifting ん', 'O ん camaleão', 'La ん camaleónica', '百变的 ん', 'रूप बदलने वाला ん', 'ん المتلوّنة'],
    ['ん copies the sound that comes after it. Before m, b and p it sounds like m; before k and g, like the "ng" of "sing". You do not have to think about it: your mouth does it by itself.',
     'O ん imita o som que vem depois. Antes de m, b e p soa como m; antes de k e g, como o "n" de "manga". Não precisa pensar nisso: a boca faz sozinha.',
     'La ん copia el sonido que viene después. Ante m, b y p suena como m; ante k y g, como la «n» de «tengo». No hace falta pensarlo: la boca lo hace sola.',
     'ん 的发音随后面的音变化：在 m、b、p 前读作 m，在 k、g 前读作 ng。不用刻意去想，嘴巴会自然做到。',
     'ん अपने बाद की ध्वनि के अनुसार ढलता है। m, b, p से पहले "म", और k, g से पहले "ङ" जैसा। सोचने की ज़रूरत नहीं: मुँह अपने आप कर लेता है।',
     'تتشكل ん بحسب الصوت الذي يليها: قبل m وb وp تُنطق ميمًا، وقبل k وg كالنون الخيشومية. لا حاجة للتفكير فيها، ففمك يفعل ذلك تلقائيًا.'],
    ('さんぽ', 'sanpo', ['a walk (sounds "sampo")', 'passeio (soa "sampo")', 'paseo (suena «sampo»)', '散步（听如 sampo）', 'सैर ("साम्पो" सुनाई देता है)', 'نزهة (تُسمع sampo)']),
    ('げんき', 'genki', ['well, full of energy', 'bem, com energia', 'bien, con energía', '精神、健康', 'स्वस्थ, ऊर्जावान', 'بخير ونشيط']))

# ── words from abroad ────────────────────────────────────────────────────

topic('gairaigo', 'foreign', 'カ',
    ['Katakana for words from abroad', 'Katakana: as palavras de fora', 'Katakana: palabras de fuera', '片假名与外来语', 'विदेशी शब्दों का काताकाना', 'الكاتاكانا للكلمات الدخيلة'],
    ['A foreign word is rebuilt with Japanese sounds: vowels are added between consonants, L becomes R and long sounds get ー. Read it aloud and you will often recognise it.',
     'A palavra estrangeira é remontada com os sons do japonês: entram vogais entre as consoantes, o L vira R e os sons longos ganham ー. Leia em voz alta e muitas vezes você vai reconhecer.',
     'La palabra extranjera se reconstruye con sonidos japoneses: se meten vocales entre las consonantes, la L pasa a R y los sonidos largos llevan ー. Léela en voz alta y muchas veces la reconocerás.',
     '外来词要用日语的音重新拼：辅音之间插入元音，L 变成 R，长音用 ー。大声读出来，常常就能认出原词。',
     'विदेशी शब्द जापानी ध्वनियों से दोबारा बनता है: व्यंजनों के बीच स्वर जुड़ते हैं, L की जगह R आता है और लंबी ध्वनि पर ー लगता है। ज़ोर से पढ़ें, अक्सर पहचान लेंगे।',
     'تُعاد صياغة الكلمة الأجنبية بأصوات يابانية: تُزاد حركات بين السواكن، وتصير اللام راءً، وتأخذ الأصوات الطويلة ー. اقرأها بصوت عالٍ وستعرفها في الغالب.'],
    ('コンピューター', 'konpyūtā', ['computer', 'computador', 'ordenador', '电脑', 'कंप्यूटर', 'حاسوب']),
    ('テレビ', 'terebi', ['television', 'televisão', 'televisión', '电视', 'टेलीविज़न', 'تلفاز']),
    ('アイスクリーム', 'aisukurīmu', ['ice cream', 'sorvete', 'helado', '冰淇淋', 'आइसक्रीम', 'مثلجات']))

topic('brands', 'foreign', 'マ',
    ['Famous brands', 'Marcas famosas', 'Marcas famosas', '知名品牌', 'मशहूर ब्रांड', 'علامات تجارية مشهورة'],
    ['Signs in Japan are a good katakana lesson. McDonald’s is マクドナルド, six beats long, so people shorten it: マック in Tokyo, マクド around Osaka. Try reading these before looking at the romaji.',
     'As placas no Japão são uma boa aula de katakana. McDonald’s vira マクドナルド, seis tempos, e por isso ganha apelido: マック em Tóquio, マクド na região de Osaka. Tente ler estas antes de olhar o romaji.',
     'Los carteles en Japón son una buena clase de katakana. McDonald’s es マクドナルド, seis tiempos, así que se abrevia: マック en Tokio, マクド en la zona de Osaka. Intenta leerlas antes de mirar el romaji.',
     '日本街头的招牌就是片假名课本。麦当劳是 マクドナルド，共六拍，所以常简称：东京说 マック，大阪一带说 マクド。先自己读，再看罗马字。',
     'जापान के साइनबोर्ड काताकाना का अच्छा पाठ हैं। McDonald’s बनता है マクドナルド, छह मात्राएँ, इसलिए छोटा नाम चलता है: टोक्यो में マック, ओसाका के आसपास マクド। रोमाजी देखने से पहले पढ़कर देखें।',
     'لافتات اليابان درس جيد في الكاتاكانا. ماكدونالدز تصير マクドナルド بست وحدات، فيختصرها الناس: マック في طوكيو وマクド في نواحي أوساكا. حاول قراءتها قبل النظر إلى الروماجي.'],
    ('マクドナルド', 'Makudonarudo', ['McDonald’s', 'McDonald’s', 'McDonald’s', '麦当劳', 'मैकडॉनल्ड्स', 'ماكدونالدز']),
    ('スターバックス', 'Sutābakkusu', ['Starbucks (スタバ)', 'Starbucks (スタバ)', 'Starbucks (スタバ)', '星巴克（スタバ）', 'स्टारबक्स (スタバ)', 'ستاربكس (スタバ)']),
    ('コカ・コーラ', 'Koka Kōra', ['Coca-Cola', 'Coca-Cola', 'Coca-Cola', '可口可乐', 'कोका-कोला', 'كوكا كولا']),
    ('グーグル', 'Gūguru', ['Google', 'Google', 'Google', '谷歌', 'गूगल', 'غوغل']),
    ('ナイキ', 'Naiki', ['Nike', 'Nike', 'Nike', '耐克', 'नाइकी', 'نايكي']))

topic('short', 'foreign', 'ス',
    ['Cut short', 'Palavras encurtadas', 'Palabras recortadas', '缩略语', 'काट-छाँटकर बने शब्द', 'كلمات مختصرة'],
    ['Long loanwords are often clipped, taking the first two beats of each part. Some of them would puzzle an English speaker.',
     'Palavras de fora muito longas costumam ser cortadas, ficando com os dois primeiros tempos de cada parte. Algumas deixariam um falante de inglês sem entender nada.',
     'Las palabras extranjeras largas suelen recortarse, quedándose con los dos primeros tiempos de cada parte. Algunas desconcertarían a un anglohablante.',
     '较长的外来语常常缩略，一般取每部分的前两拍。有些连英语母语者也猜不出来。',
     'लंबे विदेशी शब्द अक्सर काटे जाते हैं, हर हिस्से की पहली दो मात्राएँ लेकर। कुछ तो अंग्रेज़ी बोलने वाले भी न समझें।',
     'كثيرًا ما تُقص الكلمات الدخيلة الطويلة، فيؤخذ أول وحدتين من كل جزء. وبعضها يحيّر متحدث الإنجليزية نفسه.'],
    ('スマホ', 'sumaho', ['smartphone', 'smartphone', 'smartphone', '智能手机', 'स्मार्टफ़ोन', 'هاتف ذكي']),
    ('コンビニ', 'konbini', ['convenience store', 'loja de conveniência', 'tienda de conveniencia', '便利店', 'सुविधा स्टोर', 'متجر صغير']),
    ('パソコン', 'pasokon', ['personal computer', 'computador pessoal', 'ordenador personal', '个人电脑', 'निजी कंप्यूटर', 'حاسوب شخصي']))

topic('wasei', 'foreign', '和',
    ['English made in Japan', 'Inglês inventado no Japão', 'Inglés inventado en Japón', '和制英语', 'जापान में बनी अंग्रेज़ी', 'إنجليزية صُنعت في اليابان'],
    ['Some words look English but mean something else, or do not exist in English at all. Do not guess: learn them as Japanese words.',
     'Algumas palavras parecem inglês, mas significam outra coisa, ou nem existem em inglês. Não adivinhe: aprenda como palavra japonesa.',
     'Algunas palabras parecen inglés pero significan otra cosa, o ni siquiera existen en inglés. No adivines: apréndelas como palabras japonesas.',
     '有些词看着像英语，意思却不同，甚至英语里根本没有。别靠猜，把它们当日语词来记。',
     'कुछ शब्द अंग्रेज़ी लगते हैं पर अर्थ कुछ और होता है, या अंग्रेज़ी में होते ही नहीं। अंदाज़ा न लगाएँ: जापानी शब्द की तरह सीखें।',
     'بعض الكلمات تبدو إنجليزية لكن معناها مختلف أو لا وجود لها في الإنجليزية. لا تخمّن، بل تعلّمها كلمات يابانية.'],
    ('サラリーマン', 'sararīman', ['salaried office worker', 'funcionário assalariado de escritório', 'oficinista asalariado', '上班族', 'वेतनभोगी दफ़्तर कर्मचारी', 'موظف مكتب']),
    ('コンセント', 'konsento', ['wall socket (not "consent")', 'tomada (não é "consentimento")', 'enchufe (no «consentimiento»)', '插座（不是“同意”）', 'दीवार का सॉकेट ("सहमति" नहीं)', 'مقبس كهرباء (لا «موافقة»)']),
    ('マンション', 'manshon', ['apartment building (not a mansion)', 'prédio de apartamentos (não é mansão)', 'edificio de pisos (no mansión)', '公寓楼（不是豪宅）', 'अपार्टमेंट इमारत (हवेली नहीं)', 'عمارة سكنية (لا قصر)']))

topic('oldloans', 'foreign', 'パ',
    ['Not only from English', 'Nem tudo vem do inglês', 'No todo viene del inglés', '不只来自英语', 'सिर्फ़ अंग्रेज़ी से नहीं', 'ليست من الإنجليزية وحدها'],
    ['Portuguese sailors and missionaries arrived in the 16th century and left words that are still used. Dutch and German left others.',
     'Os portugueses chegaram no século XVI e deixaram palavras usadas até hoje. O holandês e o alemão deixaram outras.',
     'Los portugueses llegaron en el siglo XVI y dejaron palabras que aún se usan. El neerlandés y el alemán dejaron otras.',
     '16 世纪葡萄牙人来到日本，留下了一些沿用至今的词。荷兰语和德语也留下了一些。',
     'पुर्तगाली सोलहवीं सदी में आए और ऐसे शब्द छोड़ गए जो आज भी चलते हैं। डच और जर्मन ने भी कुछ शब्द दिए।',
     'وصل البرتغاليون في القرن السادس عشر وتركوا كلمات ما زالت مستعملة، وتركت الهولندية والألمانية غيرها.'],
    ('パン', 'pan', ['bread, from Portuguese "pão"', 'pão: veio do próprio português', 'pan, del portugués «pão»', '面包（葡语 pão）', 'रोटी, पुर्तगाली "pão" से', 'خبز، من البرتغالية pão']),
    ('ボタン', 'botan', ['button, from Portuguese "botão"', 'botão: também veio do português', 'botón, de «botão»', '纽扣（葡语 botão）', 'बटन, "botão" से', 'زر، من botão']),
    ('アルバイト', 'arubaito', ['part-time job, from German "Arbeit"', 'bico, meio período, do alemão "Arbeit"', 'trabajo por horas, del alemán «Arbeit»', '打工（德语 Arbeit）', 'पार्ट-टाइम काम, जर्मन "Arbeit" से', 'عمل جزئي، من الألمانية Arbeit']))

topic('names', 'foreign', '名',
    ['Countries and names', 'Países e nomes', 'Países y nombres', '国名与人名', 'देश और नाम', 'البلدان والأسماء'],
    ['Foreign countries and people are written in katakana too, so your own name has a katakana form, based on how it sounds and not on how it is spelled.',
     'Países e nomes estrangeiros também vão em katakana. Seu nome tem uma forma em katakana, feita pelo som e não pela grafia.',
     'Los países y nombres extranjeros también van en katakana. Tu nombre tiene una forma en katakana, hecha según el sonido y no la ortografía.',
     '外国国名和人名也用片假名。你的名字也有片假名写法，按读音而不是按拼写来定。',
     'विदेशी देश और नाम भी काताकाना में लिखे जाते हैं। आपके नाम का भी काताकाना रूप है, जो वर्तनी से नहीं, उच्चारण से बनता है।',
     'تُكتب البلدان والأسماء الأجنبية بالكاتاكانا أيضًا، ولاسمك صيغة بها مبنية على النطق لا على الإملاء.'],
    ('ブラジル', 'Burajiru', ['Brazil', 'Brasil', 'Brasil', '巴西', 'ब्राज़ील', 'البرازيل']),
    ('アメリカ', 'Amerika', ['America (the USA)', 'Estados Unidos', 'Estados Unidos', '美国', 'अमेरिका', 'أمريكا']),
    ('マリア', 'Maria', ['Maria', 'Maria', 'María', '玛丽亚', 'मारिया', 'ماريا']))

# ── curiosities ──────────────────────────────────────────────────────────

topic('arigato', 'curiosities', '謝',
    ['Arigatō is not Portuguese "obrigado"', 'Arigatō não veio de "obrigado"', 'Arigatō no viene del portugués «obrigado»', 'arigatō 并非来自葡萄牙语', 'arigatō पुर्तगाली से नहीं आया', 'arigatō ليست من البرتغالية'],
    ['ありがとう sounds like "obrigado", the Portuguese word for "thank you", but that is a coincidence. It comes from the old Japanese word ありがたい, "rare, hard to exist", and was in use before the Portuguese arrived in the 16th century.',
     'ありがとう soa parecido com "obrigado", mas é coincidência. Vem da palavra japonesa antiga ありがたい, "raro, difícil de existir", e já existia antes de os portugueses chegarem, no século XVI.',
     'ありがとう suena parecido a «obrigado», que es «gracias» en portugués, pero es casualidad. Viene de la antigua palabra japonesa ありがたい, «raro, difícil de que exista», y ya se usaba antes de que llegaran los portugueses en el siglo XVI.',
     'ありがとう 听起来像葡萄牙语的“谢谢” obrigado，但这纯属巧合。它来自日语古词 ありがたい，意为“难得的”，在 16 世纪葡萄牙人到来之前就已使用。',
     'ありがとう सुनने में पुर्तगाली के "धन्यवाद" यानी obrigado जैसा लगता है, पर यह संयोग है। यह पुराने जापानी शब्द ありがたい ("दुर्लभ, मुश्किल से होने वाला") से बना है और सोलहवीं सदी में पुर्तगालियों के आने से पहले से चलता था।',
     'تبدو ありがとう في السمع كالكلمة البرتغالية obrigado أي «شكرًا»، لكنها مصادفة. فهي من الكلمة اليابانية القديمة ありがたい أي «نادر، عسير الوجود»، وكانت مستعملة قبل وصول البرتغاليين في القرن السادس عشر.'],
    ('ありがとう', 'arigatō', ['thank you', 'obrigado', 'gracias', '谢谢', 'धन्यवाद', 'شكرًا']))

topic('lucky', 'curiosities', '四',
    ['Unlucky 4 and 9', 'Os azarados 4 e 9', 'El 4 y el 9, de mala suerte', '不吉利的 4 和 9', 'अशुभ 4 और 9', 'الرقمان 4 و9 المشؤومان'],
    ['四 can be read "shi", like 死, death; 九 can be read "ku", like 苦, suffering. Many hotels and hospitals skip room 4. 八, eight, is lucky: its shape widens towards the bottom, like growing fortune.',
     '四 pode ser lido "shi", como 死, morte; 九 pode ser lido "ku", como 苦, sofrimento. Muitos hotéis e hospitais pulam o quarto 4. Já o 八, oito, dá sorte: ele se abre para baixo, como a fortuna que cresce.',
     '四 puede leerse «shi», como 死, muerte; 九 puede leerse «ku», como 苦, sufrimiento. Muchos hoteles y hospitales se saltan la habitación 4. 八, ocho, da suerte: se ensancha hacia abajo, como la fortuna que crece.',
     '四可读 shi，与“死”同音；九可读 ku，与“苦”同音。很多酒店和医院不设 4 号房。八则吉利，字形下宽，寓意越来越兴旺。',
     '四 को "shi" पढ़ सकते हैं, जैसे 死 (मृत्यु); 九 को "ku", जैसे 苦 (कष्ट)। कई होटल और अस्पताल कमरा 4 छोड़ देते हैं। 八 (आठ) शुभ है: नीचे की ओर फैलता आकार, बढ़ती समृद्धि जैसा।',
     'يمكن قراءة 四 «shi» مثل 死 أي الموت، و九 «ku» مثل 苦 أي المعاناة. وكثير من الفنادق والمستشفيات تتخطى الغرفة 4. أما 八 فرقم حظ لأنه يتسع نحو الأسفل كالرزق المتنامي.'],
    ('四 / 死', 'shi', ['four / death', 'quatro / morte', 'cuatro / muerte', '四 / 死', 'चार / मृत्यु', 'أربعة / موت']),
    ('八', 'hachi', ['eight', 'oito', 'ocho', '八', 'आठ', 'ثمانية']))

topic('onomatopoeia', 'curiosities', 'ド',
    ['A sound for everything', 'Um som para tudo', 'Un sonido para todo', '万物皆有拟声词', 'हर चीज़ की एक ध्वनि', 'لكل شيء صوت'],
    ['Japanese has a huge stock of words that imitate sounds, and also feelings and states that make no noise at all. There is even one for silence: シーン. You will meet them all the time in manga.',
     'O japonês tem um estoque enorme de palavras que imitam sons, e também sensações e estados que não fazem barulho nenhum. Existe até uma para o silêncio: シーン. Nos mangás você vai ver o tempo todo.',
     'El japonés tiene muchísimas palabras que imitan sonidos, y también sensaciones y estados que no suenan. Hay hasta una para el silencio: シーン. En los manga aparecen todo el tiempo.',
     '日语的拟声拟态词极其丰富，连不发声的感觉和状态也有。甚至寂静也有一个词：シーン。漫画里随处可见。',
     'जापानी में ध्वनि की नकल करने वाले शब्दों का भंडार है, और ऐसी भावनाओं व अवस्थाओं के लिए भी जिनमें कोई आवाज़ नहीं। सन्नाटे के लिए भी एक है: シーン। मांगा में ये हर जगह मिलेंगे।',
     'في اليابانية مخزون ضخم من الكلمات التي تحاكي الأصوات، بل وحتى المشاعر والأحوال الصامتة. وللصمت نفسه كلمة: シーン. وستجدها في المانغا باستمرار.'],
    ('ドキドキ', 'dokidoki', ['a racing heart', 'coração disparado', 'el corazón acelerado', '心扑通扑通', 'धड़कता दिल', 'خفقان القلب']),
    ('キラキラ', 'kirakira', ['sparkling', 'brilhando', 'centelleante', '闪闪发光', 'चमचमाता', 'يتلألأ']),
    ('ニャー', 'nyā', ['meow', 'miau', 'miau', '喵', 'म्याऊँ', 'مواء']))

topic('direction', 'curiosities', '縦',
    ['No spaces, two directions', 'Sem espaços, duas direções', 'Sin espacios, dos direcciones', '不空格，两种方向', 'बिना ख़ाली जगह, दो दिशाएँ', 'بلا فراغات وباتجاهين'],
    ['Words are not separated by spaces: the change between kanji and kana shows where they begin. Text runs left to right, or top to bottom with the columns going right to left, as in novels and manga.',
     'As palavras não têm espaço entre si: a alternância entre kanji e kana mostra onde começam. O texto corre da esquerda para a direita, ou de cima para baixo com as colunas da direita para a esquerda, como em romances e mangás.',
     'Las palabras no llevan espacios: el cambio entre kanji y kana muestra dónde empiezan. El texto va de izquierda a derecha, o de arriba abajo con las columnas de derecha a izquierda, como en novelas y manga.',
     '日语词与词之间不空格，靠汉字和假名的交替来分词。可以从左到右横写，也可以从上到下竖写、列从右向左排，小说和漫画常如此。',
     'शब्दों के बीच खाली जगह नहीं होती: कांजी और काना का बदलना बताता है कि शब्द कहाँ शुरू हुआ। लिखाई बाएँ से दाएँ, या ऊपर से नीचे और स्तंभ दाएँ से बाएँ चलती है, जैसे उपन्यास और मांगा में।',
     'لا تُفصل الكلمات بفراغات، فالتناوب بين الكانجي والكانا يبيّن بدايتها. ويُكتب النص من اليسار إلى اليمين، أو من أعلى إلى أسفل بأعمدة من اليمين إلى اليسار كما في الروايات والمانغا.'],
    ('漫画', 'manga', ['comics', 'história em quadrinhos', 'historieta', '漫画', 'कॉमिक्स', 'قصص مصورة']))

topic('emoji', 'curiosities', '絵',
    ['"Emoji" is Japanese', '"Emoji" é japonês', '«Emoji» es japonés', 'emoji 是日语词', '"इमोजी" जापानी है', '«إيموجي» كلمة يابانية'],
    ['絵 (e) is picture and 文字 (moji) is character. The likeness to "emotion" is pure chance.',
     '絵 (e) é desenho e 文字 (moji) é letra, caractere. A semelhança com "emoção" é puro acaso.',
     '絵 (e) es dibujo y 文字 (moji) es letra, carácter. El parecido con «emoción» es pura casualidad.',
     '絵（e）是图画，文字（moji）就是字。它和英语 emotion 相像纯属巧合。',
     '絵 (e) यानी चित्र और 文字 (moji) यानी अक्षर। "इमोशन" से समानता महज़ संयोग है।',
     '絵 (e) تعني صورة، و文字 (moji) تعني حرفًا. وشبهها بكلمة «عاطفة» بالإنجليزية مصادفة محضة.'],
    ('絵文字', 'emoji', ['picture character', 'caractere-desenho', 'carácter-dibujo', '绘文字', 'चित्र-अक्षर', 'حرف مصوَّر']))

topic('karaoke', 'curiosities', '空',
    ['Karaoke: empty orchestra', 'Karaokê: orquestra vazia', 'Karaoke: orquesta vacía', '卡拉OK：空乐队', 'कराओके: ख़ाली ऑर्केस्ट्रा', 'كاريوكي: الأوركسترا الفارغة'],
    ['カラ is 空, empty, and オケ is short for オーケストラ, orchestra: music with the singer missing. The same 空 is the kara of karate, "empty hand".',
     'カラ é 空, vazio, e オケ é o começo de オーケストラ, orquestra: música sem o cantor. O mesmo 空 é o kara de karatê, "mão vazia".',
     'カラ es 空, vacío, y オケ es el recorte de オーケストラ, orquesta: música sin cantante. El mismo 空 es el kara de karate, «mano vacía».',
     'カラ 即“空”，オケ 是 オーケストラ（管弦乐队）的缩略：没有歌手的伴奏。空手道的“空”也是这个 kara。',
     'カラ यानी 空 (ख़ाली) और オケ, オーケストラ का छोटा रूप: बिना गायक का संगीत। कराटे ("ख़ाली हाथ") का kara भी यही 空 है।',
     'カラ هي 空 أي فارغ، وオケ اختصار オーケストラ: موسيقى بلا مغنٍّ. و空 نفسها هي kara في «كاراتيه» أي اليد الفارغة.'],
    ('カラオケ', 'karaoke', ['karaoke', 'karaokê', 'karaoke', '卡拉OK', 'कराओके', 'كاريوكي']),
    ('空手', 'karate', ['karate: empty hand', 'karatê: mão vazia', 'karate: mano vacía', '空手道', 'कराटे: ख़ाली हाथ', 'كاراتيه: اليد الفارغة']))

out = pathlib.Path(__file__).resolve().parents[1] / 'apps/mobile/assets/guide'
out.mkdir(parents=True, exist_ok=True)
(out / 'guide.json').write_text(
    json.dumps(TOPICS, ensure_ascii=False, indent=1) + '\n',
    encoding='utf-8', newline='\n')
print(len(TOPICS), 'topics')
