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


def topic(id, section, glyph, title, body, *examples, art=None):
    TOPICS.append({
        'art': art,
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
    ('休む', 'yasumu', ['to rest: a person 亻 by a tree 木', 'descansar: uma pessoa 亻 junto a uma árvore 木', 'descansar: una persona 亻 junto a un árbol 木', '休息：人 亻 靠着树 木', 'आराम करना: पेड़ 木 के पास इंसान 亻', 'يستريح: إنسان 亻 عند شجرة 木']))

topic('kanjiparts', 'start', '部',
    ['Kanji are built from parts', 'Kanji são feitos de partes', 'Los kanji se arman con piezas', '汉字由部件组成', 'कांजी हिस्सों से बनते हैं', 'الكانجي مبنية من أجزاء'],
    ['Most kanji are built from a few smaller parts, like blocks. Learn the parts and you can tell a story that explains the whole: 休 is a person 亻 resting by a tree 木. 明 is bright because the sun 日 and the moon 月 are together. Make your own little story for each new kanji, plain and a bit silly, and it will stick.',
     'A maioria dos kanji é feita de poucas partes menores, como blocos. Aprenda as partes e dá para contar uma história que explique o todo: 休 é uma pessoa 亻 descansando junto a uma árvore 木. 明 é "claro" porque o sol 日 e a lua 月 estão juntos. Invente uma historinha simples e meio boba para cada kanji novo, e ele vai grudar.',
     'La mayoría de los kanji se arman con pocas piezas menores, como bloques. Aprende las piezas y podrás contar una historia que explique el conjunto: 休 es una persona 亻 descansando junto a un árbol 木. 明 es «claro» porque el sol 日 y la luna 月 están juntos. Inventa una historia sencilla y algo tonta para cada kanji nuevo y se te quedará.',
     '大多数汉字由几个较小的部件像积木一样组成。学会部件，就能编一个故事来解释整个字：休 是一个人 亻 靠在树 木 旁休息；明 之所以“明亮”，是因为太阳 日 和月亮 月 在一起。为每个新汉字编一个简单、有点傻气的小故事，就能记牢。',
     'ज़्यादातर कांजी कुछ छोटे हिस्सों से, ब्लॉकों की तरह, बनते हैं। हिस्से सीख लें तो पूरे चिह्न को समझाने वाली कहानी बन सकती है: 休 पेड़ 木 के पास आराम करता इंसान 亻 है। 明 "उजला" है क्योंकि सूरज 日 और चाँद 月 साथ हैं। हर नए कांजी के लिए अपनी सीधी-सी, थोड़ी मज़ेदार कहानी बनाएँ, वह याद रह जाएगा।',
     'تُبنى معظم الكانجي من أجزاء صغيرة قليلة كأنها قطع بناء. تعلّم الأجزاء وستحكي قصة تشرح الرمز كله: 休 إنسان 亻 يستريح عند شجرة 木. و明 تعني «مضيء» لأن الشمس 日 والقمر 月 معًا. اخترع قصة بسيطة وطريفة لكل كانجي جديد، وستثبت في ذاكرتك.'],
    ('明るい', 'akarui', ['bright: sun 日 + moon 月', 'claro: sol 日 + lua 月', 'claro: sol 日 + luna 月', '明亮：日 + 月', 'उजला: सूरज 日 + चाँद 月', 'مضيء: شمس 日 + قمر 月']),
    art='parts')

topic('onkun', 'start', '読',
    ['ON and KUN readings', 'Leituras ON e KUN', 'Lecturas ON y KUN', '音读与训读', 'ON और KUN पठन', 'قراءتا ON و KUN'],
    ['ON came with the character from China and usually appears in words made of two or more kanji, like 日本人 (nihonjin). KUN is the Japanese word for the idea, usually used when the kanji is alone, like 人 (hito). You do not need to memorise the lists: learn the readings through words.',
     'ON veio junto com o caractere, da China, e aparece em palavras de dois ou mais kanji, como 日本人 (nihonjin). KUN é a palavra japonesa para a ideia, usada em geral quando o kanji está sozinho, como 人 (hito). Não precisa decorar as listas: aprenda as leituras pelas palavras.',
     'ON llegó con el carácter desde China y suele aparecer en palabras de dos o más kanji, como 日本人 (nihonjin). KUN es la palabra japonesa para la idea, normalmente cuando el kanji va solo, como 人 (hito). No memorices las listas: aprende las lecturas con palabras.',
     '音读随汉字从中国传来，多用于两个以上汉字组成的词，如 日本人（nihonjin）。训读是日语固有的读法，一般用于单独的汉字，如 人（hito）。不必背读音表，通过单词来记。',
     'ON चीन से चिह्न के साथ आया और दो या अधिक कांजी वाले शब्दों में दिखता है, जैसे 日本人 (nihonjin)। KUN उस विचार का जापानी शब्द है, आम तौर पर जब कांजी अकेला हो, जैसे 人 (hito)। सूचियाँ रटने की ज़रूरत नहीं: शब्दों से पढ़ना सीखें।',
     'ON جاءت مع الرمز من الصين وتظهر في كلمات من رمزين أو أكثر، مثل 日本人 (nihonjin). وKUN هي الكلمة اليابانية للفكرة، وتُستعمل غالبًا حين يأتي الكانجي وحده، مثل 人 (hito). لا داعي لحفظ القوائم: تعلّم القراءات من خلال الكلمات.'],
    ('日本人', 'nihonjin (ON)', ['Japanese person', 'pessoa japonesa', 'persona japonesa', '日本人', 'जापानी व्यक्ति', 'ياباني']),
    ('人', 'hito (KUN)', ['person', 'pessoa', 'persona', '人', 'व्यक्ति', 'شخص']),
    ('食べる', 'taberu (KUN)', ['to eat: a kanji followed by hiragana', 'comer: um kanji seguido de hiragana', 'comer: un kanji seguido de hiragana', '吃：汉字后面跟着平假名', 'खाना: कांजी के बाद हिरागाना', 'يأكل: كانجي يتبعه هيراغانا']), art='kunon')

topic('jlpt', 'start', '級',
    ['N5 to N1', 'Do N5 ao N1', 'Del N5 al N1', '从 N5 到 N1', 'N5 से N1 तक', 'من N5 إلى N1'],
    ['The levels of the Japanese-Language Proficiency Test (JLPT). N5 is the first and N1 the most advanced. Kippu organises the kanji by them.',
     'São os níveis do exame de proficiência em japonês (JLPT). O N5 é o primeiro e o N1 o mais avançado. O Kippu organiza os kanji por eles.',
     'Son los niveles del examen de japonés (JLPT). El N5 es el primero y el N1 el más avanzado. Kippu ordena los kanji según ellos.',
     '日语能力考试（JLPT）的级别。N5 最基础，N1 最高。Kippu 按级别安排汉字。',
     'जापानी भाषा दक्षता परीक्षा (JLPT) के स्तर। N5 पहला है और N1 सबसे ऊँचा। Kippu कांजी इन्हीं के अनुसार रखता है।',
     'مستويات اختبار الكفاءة في اليابانية (JLPT). ‏N5 هو الأول وN1 الأعلى. ويرتّب Kippu الكانجي بحسبها.'])


# ── how to study ─────────────────────────────────────────────────────────

topic('route', 'study', '道',
    ['A route that works', 'Um caminho que funciona', 'Un camino que funciona', '行之有效的学习路线', 'एक कारगर रास्ता', 'مسار يؤتي ثماره'],
    ['Start with hiragana: with a few days of practice you can read all of it, and everything else depends on it. Then go for kanji and words, and add katakana alongside: it is harder to tell apart but quick to learn. Leave grammar for when you already know a good number of words. Sentences are much easier when most of the pieces are familiar.',
     'Comece pelo hiragana: com alguns dias de prática você já lê tudo, e todo o resto depende dele. Depois vá para os kanji e as palavras, e aprenda o katakana ao lado: é mais difícil de distinguir, mas rápido de aprender. Deixe a gramática para quando você já souber um bom número de palavras. As frases ficam bem mais fáceis quando quase todas as peças são conhecidas.',
     'Empieza por el hiragana: con unos días de práctica podrás leerlo todo, y lo demás depende de él. Después pasa a los kanji y las palabras, y aprende el katakana a la vez: cuesta más distinguirlo, pero se aprende rápido. Deja la gramática para cuando ya conozcas un buen número de palabras. Las frases son mucho más fáciles cuando casi todas las piezas te suenan.',
     '先学平假名：练几天就能全部认读，其余一切都要靠它。接着学汉字和词语，同时学片假名：它更容易混淆，但很快就能学会。语法留到已经认识不少词语之后。当大部分零件都熟悉时，句子会容易得多。',
     'हिरागाना से शुरू करें: कुछ दिन के अभ्यास से आप सब पढ़ने लगेंगे, और बाकी सब कुछ इसी पर टिका है। फिर कांजी और शब्दों पर जाएँ और साथ-साथ काताकाना सीखें: इसे पहचानना कठिन है पर यह जल्दी सीखा जाता है। व्याकरण तब के लिए छोड़ें जब आप काफ़ी शब्द जान चुके हों। जब ज़्यादातर टुकड़े जाने-पहचाने हों तो वाक्य कहीं आसान हो जाते हैं।',
     'ابدأ بالهيراغانا: بعد أيام من التدريب ستقرأها كلها، وكل ما بعدها يعتمد عليها. ثم انتقل إلى الكانجي والكلمات، وتعلّم الكاتاكانا معها: هي أصعب في التمييز لكنها سريعة التعلّم. وأجّل القواعد إلى أن تعرف عددًا جيدًا من الكلمات. فالجمل أسهل بكثير حين تكون معظم أجزائها مألوفة.'],
    art='route')

topic('srs', 'study', '復',
    ['Why cards come back', 'Por que os cartões voltam', 'Por qué las tarjetas vuelven', '为什么卡片会再次出现', 'कार्ड वापस क्यों आते हैं', 'لماذا تعود البطاقات'],
    ['You remember best by recalling something right before you would forget it. So each card comes back after a gap that grows every time you get it right (1 day, 3, 7, then weeks and months), and returns soon if you miss. Be honest with yourself: if you guessed or hesitated a lot, count it as missed. That is what makes the schedule work. A few minutes every day beat one long session a week.',
     'A gente lembra melhor quando recorda algo pouco antes de esquecer. Por isso cada cartão volta depois de um intervalo que cresce a cada acerto (1 dia, 3, 7, depois semanas e meses) e volta logo se você errar. Seja sincero consigo mesmo: se você chutou ou hesitou muito, conte como erro. É isso que faz o calendário funcionar. Alguns minutos por dia valem mais que uma sessão longa por semana.',
     'Se recuerda mejor cuando se evoca algo justo antes de olvidarlo. Por eso cada tarjeta vuelve tras un intervalo que crece con cada acierto (1 día, 3, 7, luego semanas y meses) y regresa pronto si fallas. Sé sincero contigo mismo: si adivinaste o dudaste mucho, cuéntala como fallada. Eso es lo que hace funcionar el calendario. Unos minutos cada día valen más que una sesión larga a la semana.',
     '在快要忘记之前回想起来，记得最牢。所以每张卡片答对后，间隔会越来越长（1 天、3 天、7 天，然后是几周、几个月）；答错则很快再出现。请对自己诚实：如果是猜的或犹豫了很久，就算答错。这样复习计划才有效。每天几分钟，胜过每周一次的长时间学习。',
     'हम तब सबसे अच्छा याद रखते हैं जब भूलने से ठीक पहले कुछ दोबारा याद करते हैं। इसलिए हर कार्ड सही होने पर बढ़ते अंतराल के बाद लौटता है (1 दिन, 3, 7, फिर हफ़्ते और महीने) और ग़लत होने पर जल्दी लौट आता है। अपने साथ ईमानदार रहें: अगर अंदाज़े से बताया या बहुत झिझके, तो उसे ग़लत गिनें। इसी से यह कार्यक्रम काम करता है। हर दिन कुछ मिनट, हफ़्ते में एक लंबे सत्र से बेहतर हैं।',
     'نتذكّر أفضل حين نستحضر المعلومة قبل أن ننساها بقليل. لذلك تعود كل بطاقة بعد فترة تطول مع كل إجابة صحيحة (يوم، ثم 3، ثم 7، ثم أسابيع وشهور)، وتعود سريعًا إن أخطأت. كن صادقًا مع نفسك: إن خمّنت أو ترددت كثيرًا فاحسبها خطأ، فهذا ما يجعل الجدول ينجح. وبضع دقائق كل يوم خير من جلسة طويلة في الأسبوع.'],
    art='srs')

topic('pace', 'study', '量',
    ['How much a day', 'Quanto por dia', 'Cuánto al día', '每天学多少', 'रोज़ कितना', 'كم في اليوم'],
    ['Small and steady wins. Five new kanji a day is about 35 a week, a good pace that keeps the reviews light. If reviews start to pile up, slow down on new ones for a few days instead of giving up. Missed a day? It happens. Come back and do the reviews first.',
     'Pouco e todo dia vence. Cinco kanji novos por dia dão uns 35 por semana, um bom ritmo que mantém as revisões leves. Se as revisões começarem a acumular, diminua os novos por alguns dias em vez de desistir. Perdeu um dia? Acontece. Volte e faça primeiro as revisões.',
     'Poco y constante gana. Cinco kanji nuevos al día son unos 35 a la semana, un buen ritmo que mantiene ligeros los repasos. Si los repasos empiezan a acumularse, baja el ritmo de los nuevos unos días en vez de rendirte. ¿Faltaste un día? Pasa. Vuelve y haz primero los repasos.',
     '细水长流最有效。每天 5 个新汉字，一周约 35 个，节奏适中，复习也不会堆积。如果复习开始积压，就先放慢几天新字，而不是放弃。落下一天？很正常，回来先做复习。',
     'थोड़ा-थोड़ा पर रोज़ जीतता है। रोज़ पाँच नए कांजी यानी हफ़्ते में लगभग 35, यह अच्छी रफ़्तार है जिससे दोहराव हल्का रहता है। अगर दोहराव जमा होने लगें, तो हार मानने के बजाय कुछ दिन नए कांजी कम कर दें। एक दिन छूट गया? ऐसा होता है। लौटें और पहले दोहराव करें।',
     'القليل المنتظم هو الأفضل. خمسة كانجي جديدة في اليوم تعني نحو 35 في الأسبوع، وهي وتيرة جيدة تُبقي المراجعات خفيفة. وإن بدأت المراجعات تتراكم فأبطئ الجديد بضعة أيام بدل أن تستسلم. فاتك يوم؟ يحدث ذلك. عد وابدأ بالمراجعات.'])

topic('aloud', 'study', '声',
    ['Say it out loud', 'Fale em voz alta', 'Dilo en voz alta', '大声读出来', 'ज़ोर से बोलें', 'انطقها بصوت عالٍ'],
    ['From the first day, say each kana and word out loud, and press the speaker button to hear it before you answer. Your mouth learns the sounds, and later you will understand people speaking much better. Do not worry about a perfect accent: be clear, keep the beats even and copy what you hear.',
     'Desde o primeiro dia, diga cada kana e cada palavra em voz alta e aperte o botão de áudio para ouvir antes de responder. A boca aprende os sons e, mais tarde, você entende bem melhor quem fala. Não se preocupe com um sotaque perfeito: seja claro, mantenha os tempos regulares e imite o que ouve.',
     'Desde el primer día, di cada kana y cada palabra en voz alta y pulsa el botón de audio para oírla antes de responder. La boca aprende los sonidos y, más adelante, entenderás mucho mejor a quien habla. No te preocupes por un acento perfecto: sé claro, mantén los tiempos regulares e imita lo que oyes.',
     '从第一天起，就把每个假名和词语大声读出来，回答前先按发音按钮听一听。嘴巴学会了这些音，以后听别人说话也会好懂得多。不必追求完美口音：读清楚、拍子均匀、模仿你听到的就好。',
     'पहले दिन से हर काना और शब्द ज़ोर से बोलें और जवाब देने से पहले स्पीकर बटन दबाकर सुनें। मुँह ध्वनियाँ सीख लेता है, और आगे चलकर आप बोलने वालों को कहीं बेहतर समझेंगे। उच्चारण के पूर्ण होने की चिंता न करें: साफ़ बोलें, मात्राएँ बराबर रखें और जो सुनें उसकी नक़ल करें।',
     'منذ اليوم الأول انطق كل رمز وكل كلمة بصوت عالٍ، واضغط زر السماعة لتسمعها قبل أن تجيب. يتعلّم فمك الأصوات، وستفهم لاحقًا من يتكلم أفضل بكثير. لا تقلق من لكنة مثالية: كن واضحًا، وحافظ على انتظام الوحدات، وقلّد ما تسمعه.'])

topic('whyfirst', 'study', '語',
    ['Words before grammar', 'Palavras antes da gramática', 'Palabras antes que gramática', '先词语，后语法', 'व्याकरण से पहले शब्द', 'الكلمات قبل القواعد'],
    ['Grammar explains how the pieces fit, so it helps to know the pieces first. A good rule is that each new lesson should be mostly familiar, with only a little new: about four parts known to one part new. Build your kanji and words first, and the grammar will click much faster.',
     'A gramática explica como as peças se encaixam, então ajuda conhecer as peças antes. Uma boa regra é que cada lição nova seja quase toda conhecida, com só um pouco de novidade: mais ou menos quatro partes conhecidas para uma nova. Construa primeiro seus kanji e palavras, e a gramática vai fazer sentido bem mais rápido.',
     'La gramática explica cómo encajan las piezas, así que conviene conocer antes las piezas. Una buena regla es que cada lección nueva sea casi toda conocida y solo un poco nueva: más o menos cuatro partes conocidas por una nueva. Construye antes tus kanji y palabras y la gramática te encajará mucho más rápido.',
     '语法解释各个零件如何拼合，所以最好先认识这些零件。一个好办法是让每节新内容大部分已经熟悉，只有一小部分是新的：大约四份熟悉、一份新鲜。先积累汉字和词语，语法会更快开窍。',
     'व्याकरण बताता है कि टुकड़े कैसे जुड़ते हैं, इसलिए पहले टुकड़ों को जानना मदद करता है। एक अच्छा नियम है कि हर नया पाठ ज़्यादातर जाना-पहचाना हो और थोड़ा-सा ही नया: लगभग चार हिस्से जाने हुए, एक नया। पहले कांजी और शब्द बनाएँ, फिर व्याकरण बहुत जल्दी समझ आएगा।',
     'تشرح القواعد كيف تتركب الأجزاء، لذا يفيد أن تعرف الأجزاء أولًا. وقاعدة جيدة أن يكون كل درس جديد مألوفًا في معظمه وفيه قليل من الجديد: نحو أربعة أجزاء معروفة مقابل جزء جديد. ابنِ كانجيك وكلماتك أولًا، وستفهم القواعد أسرع بكثير.'])

topic('wall', 'study', '壁',
    ['The wall after the basics', 'A parede depois do básico', 'El muro tras lo básico', '入门之后的“瓶颈”', 'शुरुआत के बाद की दीवार', 'جدار ما بعد الأساسيات'],
    ['After the beginner stage, many people hit a wall: the material gets harder, progress feels slow and it is tempting to quit. It is normal, and it passes. Lean on the kanji and words you built so far, keep your daily habit even if small, and remember that feeling lost is part of learning, not a sign you are failing.',
     'Depois da fase iniciante, muita gente bate numa parede: o material fica mais difícil, o progresso parece lento e dá vontade de desistir. É normal e passa. Apoie-se nos kanji e nas palavras que você já construiu, mantenha o hábito diário mesmo que pequeno e lembre que se sentir perdido faz parte de aprender, não é sinal de fracasso.',
     'Tras la etapa de principiante, mucha gente choca con un muro: el material se vuelve más difícil, el progreso parece lento y dan ganas de dejarlo. Es normal y pasa. Apóyate en los kanji y las palabras que ya has construido, mantén el hábito diario aunque sea pequeño y recuerda que sentirse perdido forma parte de aprender, no es señal de fracaso.',
     '过了入门阶段，很多人会遇到瓶颈：内容变难，进步显得缓慢，让人想放弃。这很正常，也会过去。依靠你已经积累的汉字和词语，保持每天学一点的习惯，哪怕很少；感到迷茫是学习的一部分，并不意味着你失败了。',
     'शुरुआती दौर के बाद कई लोग एक दीवार से टकराते हैं: सामग्री कठिन हो जाती है, प्रगति धीमी लगती है और छोड़ देने का मन करता है। यह सामान्य है और गुज़र जाता है। अब तक बनाए कांजी और शब्दों का सहारा लें, रोज़ की आदत थोड़ी ही सही बनाए रखें, और याद रखें कि भटका हुआ महसूस करना सीखने का हिस्सा है, असफलता का संकेत नहीं।',
     'بعد مرحلة المبتدئ يصطدم كثيرون بجدار: تصبح المادة أصعب، ويبدو التقدم بطيئًا، وتغري فكرة التوقف. هذا طبيعي وسيمرّ. اعتمد على الكانجي والكلمات التي بنيتها، واحتفظ بعادتك اليومية ولو صغيرة، وتذكّر أن الشعور بالضياع جزء من التعلّم وليس علامة فشل.'])

# ── writing and sounds ───────────────────────────────────────────────────

topic('vowels', 'sounds', 'あ',
    ['The five vowels', 'As cinco vogais', 'Las cinco vocales', '五个元音', 'पाँच स्वर', 'الحركات الخمس'],
    ['[[a]] [[i]] [[u]] [[e]] [[o]]: short and always the same, much like in Spanish or Italian. Almost every kana is a consonant plus one of them; ん is the one that stands alone.',
     '[[a]] [[i]] [[u]] [[e]] [[o]]: curtas e sempre iguais, parecidas com as do português (e e o fechados). Quase todo kana é uma consoante mais uma delas; ん é o único que fica sozinho.',
     '[[a]] [[i]] [[u]] [[e]] [[o]]: cortas y siempre iguales, como en español. Casi todos los kana son consonante más vocal; ん va solo.',
     '[[a]] [[i]] [[u]] [[e]] [[o]]：短促且发音固定。几乎每个假名都是辅音加元音，只有 ん 单独成音。',
     '[[a]] [[i]] [[u]] [[e]] [[o]]: छोटे और हमेशा एक जैसे। लगभग हर काना एक व्यंजन और इनमें से एक स्वर है; ん अकेला खड़ा होता है।',
     '[[a]] [[i]] [[u]] [[e]] [[o]]: قصيرة وثابتة النطق. يكاد كل رمز كانا يكون حرفًا ساكنًا مع إحداها، وحده ん ينفرد بنفسه.'],
    ('あいうえお', 'a i u e o', ['the first line of the table', 'a primeira linha da tabela', 'la primera fila de la tabla', '五十音图第一行', 'तालिका की पहली पंक्ति', 'السطر الأول من الجدول']), art='vowels')

topic('dakuten', 'writing', '゛',
    ['The marks ゛ and ゜', 'Os sinais ゛ e ゜', 'Las marcas ゛ y ゜', '浊点 ゛ 与半浊点 ゜', 'चिह्न ゛ और ゜', 'العلامتان ゛ و ゜'],
    ['Some sounds come in pairs: a plain one and a voiced one. Add two small strokes ゛ (dakuten, "ten-ten") at the top right of a kana and the sound gets a buzz in the throat: か (ka) → が (ga), さ (sa) → ざ (za), た (ta) → だ (da). Put a finger on your throat and say "k", then "g": only the second one vibrates. The は line (ha hi fu he ho) is special because it has two versions: the two strokes turn it into [[b]] (は → ば ba) and a small circle ゜ (handakuten, "maru") turns it into [[p]] (は → ぱ pa). So one shape can sound three ways: ha, ba, pa. The marks always sit at the top right and never change the rest of the drawing.',
     'Alguns sons vêm em pares: um "seco" e um "vibrado". Ao colocar dois tracinhos ゛ (dakuten, "ten-ten") no canto superior direito do kana, o som passa a vibrar na garganta: か (ka) → が (ga), さ (sa) → ざ (za), た (ta) → だ (da). Ponha um dedo na garganta e diga "k" e depois "g": só o segundo vibra. A linha は (ha hi fu he ho) é especial, porque tem duas versões: os dois tracinhos a transformam em [[b]] (は → ば ba) e uma bolinha ゜ (handakuten, "maru") a transforma em [[p]] (は → ぱ pa). Assim, um mesmo desenho pode ter três sons: ha, ba, pa. Os sinais ficam sempre no alto, à direita, e não mudam o resto do desenho.',
     'Algunos sonidos vienen en parejas: uno «seco» y otro «sonoro». Si añades dos rayitas ゛ (dakuten, «ten-ten») arriba a la derecha del kana, el sonido vibra en la garganta: か (ka) → が (ga), さ (sa) → ざ (za), た (ta) → だ (da). Pon un dedo en la garganta y di «k» y luego «g»: solo vibra la segunda. La fila は (ha hi fu he ho) es especial porque tiene dos versiones: las dos rayitas la convierten en [[b]] (は → ば ba) y un circulito ゜ (handakuten, «maru») la convierte en [[p]] (は → ぱ pa). Así, un mismo dibujo puede sonar de tres maneras: ha, ba, pa. Las marcas van siempre arriba a la derecha y no cambian el resto del dibujo.',
     '有些音成对出现：一个清音，一个浊音。在假名右上角加两个小点 ゛（浊点，日语叫“ten-ten”），声带就会振动：か（ka）→ が（ga），さ（sa）→ ざ（za），た（ta）→ だ（da）。把手指放在喉咙上，先读 k 再读 g，只有后者会震动。は 行（ha hi fu he ho）比较特别，有两种变化：加两个小点变成 [[b]]（は → ば ba），加一个小圆圈 ゜（半浊点，日语叫“maru”）变成 [[p]]（は → ぱ pa）。所以同一个字形可以读 ha、ba、pa 三种音。这些符号总在右上角，不改变假名本身的写法。',
     'कुछ ध्वनियाँ जोड़ी में आती हैं: एक "सूखी" और एक "घोष"। काना के ऊपर दाईं ओर दो छोटी रेखाएँ ゛ (दाकुतेन, "तेन-तेन") लगाने से ध्वनि में गले का कंपन आ जाता है: か (ka) → が (ga), さ (sa) → ざ (za), た (ta) → だ (da)। गले पर उँगली रखकर पहले "k" और फिर "g" बोलें: कंपन सिर्फ़ दूसरे में होता है। は पंक्ति (ha hi fu he ho) ख़ास है, क्योंकि इसके दो रूप हैं: दो रेखाएँ इसे [[b]] बना देती हैं (は → ば ba) और एक छोटा गोला ゜ (हानदाकुतेन, "मारु") इसे [[p]] (は → ぱ pa)। यानी एक ही आकृति तीन ध्वनियाँ दे सकती है: ha, ba, pa। ये चिह्न हमेशा ऊपर दाईं ओर लगते हैं और काना का बाकी आकार नहीं बदलते।',
     'تأتي بعض الأصوات في أزواج: صوت «جاف» وآخر «مجهور». إذا وضعت شرطتين صغيرتين ゛ (داكوتين، ويسمّونها «تن-تن») في أعلى الرمز جهة اليمين صار الصوت يهتز في الحنجرة: か (ka) تصبح が (ga)، و さ (sa) تصبح ざ (za)، و た (ta) تصبح だ (da). ضع إصبعك على حنجرتك وقل k ثم g: الثاني وحده يهتز. أما سطر は (ha hi fu he ho) فهو مميز لأن له صيغتين: الشرطتان تحوّلانه إلى [[b]] (は تصبح ば ba)، والدائرة الصغيرة ゜ (هانداكوتين، «مارو») تحوّله إلى [[p]] (は تصبح ぱ pa). فالشكل الواحد قد يُنطق بثلاثة أصوات: ha وba وpa. وتبقى العلامتان دائمًا في الأعلى ولا تغيّران باقي الرسم.'],
    ('か → が', 'ka → ga', ['the same shape, voiced', 'o mesmo desenho, sonorizado', 'la misma forma, sonora', '字形相同，变浊音', 'वही आकार, घोष ध्वनि', 'الشكل نفسه بصوت مجهور']),
    ('は → ば → ぱ', 'ha → ba → pa', ['h, b and p', 'h, b e p', 'h, b y p', 'h、b、p', 'h, b और p', 'h وb وp']), art='dakuten')

topic('kanamethod', 'writing', '習',
    ['Learning the kana row by row', 'Aprendendo o kana linha a linha', 'Aprender el kana fila a fila', '一行一行学假名', 'काना को पंक्ति-पंक्ति सीखना', 'تعلّم الكانا سطرًا سطرًا'],
    ['Take the table one row of five at a time: a, k, s, t, n, h, m, y, r, then わ を ん. For each kana, hear the sound, link its shape to a picture or a story in your head, then test yourself. Wait a few minutes and test again. At first, reading is enough: writing by hand can wait, since it takes much longer. One or two rows a day is a comfortable pace.',
     'Estude a tabela uma linha de cinco por vez: a, k, s, t, n, h, m, y, r e depois わ を ん. Para cada kana, ouça o som, ligue o desenho a uma imagem ou história na cabeça e depois teste a si mesmo. Espere alguns minutos e teste de novo. No começo, ler já basta: escrever à mão pode esperar, pois leva muito mais tempo. Uma ou duas linhas por dia é um ritmo confortável.',
     'Estudia la tabla de cinco en cinco, fila por fila: a, k, s, t, n, h, m, y, r y luego わ を ん. Con cada kana, escucha el sonido, une su forma a una imagen o historia mental y después ponte a prueba. Espera unos minutos y vuelve a probar. Al principio basta con leer: escribir a mano puede esperar, porque lleva mucho más tiempo. Una o dos filas al día es un ritmo cómodo.',
     '按五个一行来学五十音图：a、k、s、t、n、h、m、y、r，最后是 わ を ん。每个假名先听发音，再把字形和脑中的图像或小故事联系起来，然后自测。隔几分钟再测一次。刚开始只要会认读就够了：手写可以晚点再学，因为它要花多得多的时间。每天学一到两行是比较舒服的节奏。',
     'तालिका को पाँच-पाँच की एक पंक्ति करके पढ़ें: a, k, s, t, n, h, m, y, r, फिर わ を ん। हर काना की ध्वनि सुनें, उसके आकार को मन में किसी चित्र या कहानी से जोड़ें, फिर ख़ुद को परखें। कुछ मिनट रुककर फिर परखें। शुरू में पढ़ना काफ़ी है: हाथ से लिखना बाद में हो सकता है, क्योंकि उसमें बहुत ज़्यादा समय लगता है। दिन में एक-दो पंक्तियाँ आरामदायक रफ़्तार है।',
     'تعلّم الجدول خمسةً خمسةً، سطرًا بعد سطر: a وk وs وt وn وh وm وy وr ثم わ を ん. لكل رمز: استمع إلى صوته، واربط شكله بصورة أو قصة في ذهنك، ثم اختبر نفسك. انتظر بضع دقائق واختبر مرة أخرى. في البداية تكفي القراءة: الكتابة باليد يمكن أن تنتظر لأنها تستغرق وقتًا أطول بكثير. سطر أو سطران في اليوم وتيرة مريحة.'])

topic('lookalike', 'writing', '似',
    ['Look-alikes', 'Parecidos', 'Parecidos', '容易混淆的假名', 'मिलते-जुलते चिह्न', 'رموز متشابهة'],
    ['A few kana are easy to mix up at first. Look at the small differences: あ and お; ぬ, ね, れ, め and わ; る and ろ; う and つ. In katakana, watch シ and ツ (the strokes lean differently) and ソ and ン. Seeing them side by side a few times is enough to tell them apart.',
     'Alguns kana são fáceis de confundir no começo. Repare nas pequenas diferenças: あ e お; ぬ, ね, れ, め e わ; る e ろ; う e つ. No katakana, atenção a シ e ツ (os traços se inclinam de modo diferente) e a ソ e ン. Vê-los lado a lado algumas vezes já basta para distingui-los.',
     'Algunos kana son fáciles de confundir al principio. Fíjate en las pequeñas diferencias: あ y お; ぬ, ね, れ, め y わ; る y ろ; う y つ. En katakana, cuidado con シ y ツ (los trazos se inclinan distinto) y con ソ y ン. Verlos lado a lado unas cuantas veces basta para distinguirlos.',
     '有些假名一开始很容易混淆，注意它们细微的差别：あ 和 お；ぬ、ね、れ、め 和 わ；る 和 ろ；う 和 つ。片假名里要留意 シ 和 ツ（笔画倾斜方向不同）以及 ソ 和 ン。把它们并排看几次，就能分清。',
     'कुछ काना शुरू में आसानी से गड़बड़ा जाते हैं। छोटे अंतर देखें: あ और お; ぬ, ね, れ, め और わ; る और ろ; う और つ। काताकाना में シ और ツ (रेखाओं का झुकाव अलग है) तथा ソ और ン पर ध्यान दें। इन्हें कुछ बार साथ-साथ देखना अंतर पहचानने के लिए काफ़ी है।',
     'تلتبس بعض الرموز في البداية، فانتبه إلى الفروق الصغيرة: あ وお؛ وぬ وね وれ وめ وわ؛ وる وろ؛ وう وつ. وفي الكاتاكانا انتبه إلى シ وツ (يختلف ميل الخطوط) وإلى ソ وン. ومشاهدتها جنبًا إلى جنب بضع مرات تكفي للتمييز بينها.'],
    art='lookalike')

topic('typing', 'writing', '打',
    ['Typing in Japanese', 'Digitando em japonês', 'Escribir en japonés', '日语输入', 'जापानी में टाइप करना', 'الكتابة باليابانية'],
    ['You do not need a special Japanese keyboard. Add Japanese as a language on your phone or computer and type in romaji: typing "nihon" gives にほん, and the suggestion bar offers 日本. Press space or tap the suggestion to turn kana into kanji. Type "nn" for ん before a vowel, and double the consonant for the small っ: "kitte" gives きって.',
     'Você não precisa de um teclado japonês especial. Adicione o japonês como idioma no celular ou no computador e digite em romaji: "nihon" vira にほん, e a barra de sugestões oferece 日本. Aperte espaço ou toque na sugestão para transformar kana em kanji. Digite "nn" para ん antes de uma vogal e dobre a consoante para o っ pequeno: "kitte" vira きって.',
     'No necesitas un teclado japonés especial. Añade el japonés como idioma en el móvil o el ordenador y escribe en romaji: «nihon» da にほん, y la barra de sugerencias ofrece 日本. Pulsa espacio o toca la sugerencia para convertir el kana en kanji. Escribe «nn» para ん antes de una vocal y dobla la consonante para la っ pequeña: «kitte» da きって.',
     '不需要专门的日语键盘。在手机或电脑上添加日语输入法，用罗马字输入：输入 nihon 得到 にほん，候选栏会给出 日本。按空格或点选候选词，就能把假名变成汉字。在元音前输入 nn 得到 ん，重复辅音得到小 っ：输入 kitte 得到 きって。',
     'आपको अलग जापानी कीबोर्ड की ज़रूरत नहीं। फ़ोन या कंप्यूटर में जापानी भाषा जोड़ें और रोमाजी में टाइप करें: "nihon" से にほん बनता है और सुझाव पट्टी 日本 देती है। काना को कांजी में बदलने के लिए स्पेस दबाएँ या सुझाव छुएँ। स्वर से पहले ん के लिए "nn" लिखें, और छोटे っ के लिए व्यंजन दोहराएँ: "kitte" से きって।',
     'لا تحتاج إلى لوحة مفاتيح يابانية خاصة. أضف اليابانية كلغة في هاتفك أو حاسوبك واكتب بالروماجي: كتابة nihon تعطي にほん، ويقترح شريط الاقتراحات 日本. اضغط المسافة أو المس الاقتراح لتحويل الكانا إلى كانجي. اكتب nn للحرف ん قبل حركة، وكرّر الحرف الساكن للـ っ الصغيرة: kitte تعطي きって.'],
    ('日本', 'nihon', ['type nihon, choose 日本', 'digite nihon e escolha 日本', 'escribe nihon y elige 日本', '输入 nihon，选择 日本', 'nihon लिखें और 日本 चुनें', 'اكتب nihon واختر 日本']))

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
    ('が・っ・こ・う', 'ga-k-ko-u', ['four beats: school', 'quatro tempos: escola', 'cuatro tiempos: escuela', '四拍：学校', 'चार मात्राएँ: स्कूल', 'أربع وحدات: مدرسة']), art='beats')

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
    ['In Tokyo speech, the vowels [[i]] and [[u]] often go almost silent between sounds like k, s and t, or at the end of a sentence. です sounds like "dess", すき like "ski". The beat is still there.',
     'Na fala de Tóquio, as vogais [[i]] e [[u]] muitas vezes quase somem entre sons como k, s e t, ou no fim da frase. です soa "dess", すき soa "ski". O tempo da vogal continua lá.',
     'En el habla de Tokio, las vocales [[i]] y [[u]] suelen quedar casi mudas entre sonidos como k, s y t, o al final de la frase. です suena «dess», すき suena «ski». El tiempo sigue ahí.',
     '在东京话里，元音 [[i]] 和 [[u]] 在 k、s、t 等清辅音之间或句尾常常几乎听不见：です 听起来像“dess”，すき 像“ski”。但这一拍依然存在。',
     'टोक्यो की बोली में स्वर [[i]] और [[u]] अक्सर k, s, t जैसी ध्वनियों के बीच या वाक्य के अंत में लगभग गायब हो जाते हैं। です "देस्" और すき "स्की" सुनाई देता है। मात्रा फिर भी रहती है।',
     'في لهجة طوكيو تكاد الحركتان [[i]] و[[u]] لا تُسمعان بين أصوات مثل k وs وt أو في آخر الجملة: です تُسمع «ديس»، وすき «سكي». لكن الوحدة الزمنية تبقى.'],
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
    ('箸 / 橋', 'háshi / hashí', ['chopsticks / bridge (Tokyo)', 'hashi / ponte (em Tóquio)', 'palillos / puente (en Tokio)', '筷子 / 桥（东京音）', 'चॉपस्टिक / पुल (टोक्यो)', 'عيدان الأكل / جسر (طوكيو)']), art='pitch')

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
