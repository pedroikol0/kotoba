/// A picture to hang each kana on: what the shape looks like, and a word that
/// sounds like it. [en, pt, es]; the other languages are given the English.
library;

import '../../l10n/locale_controller.dart';

const _stories = <String, List<String>>{
  "あ": [
    "A cross with a loop: an ant on a hill shouts \"ah!\"",
    "Uma cruz com um laço: uma formiga no morro grita \"ah!\"",
    "Una cruz con un lazo: una hormiga en el cerro grita \"¡ah!\"",
  ],
  "い": [
    "Two eels side by side, one longer: \"eee!\"",
    "Duas enguias lado a lado, uma maior: \"iii!\"",
    "Dos anguilas lado a lado, una más larga: \"¡iii!\"",
  ],
  "う": [
    "A little hat over a curved slide: \"ooo!\" as you whoosh down",
    "Um chapeuzinho sobre um tobogã curvo: \"uuu!\" na descida",
    "Un sombrerito sobre un tobogán curvo: \"¡uuu!\" al bajar",
  ],
  "え": [
    "An exotic bird with a crest and a long tail: \"eh?\"",
    "Uma ave exótica com crista e cauda longa: \"é?\"",
    "Un ave exótica con cresta y cola larga: \"¿eh?\"",
  ],
  "お": [
    "A golfer swinging, the ball flies and everyone says \"oh!\"",
    "Um golfista dá a tacada, a bola voa e todos dizem \"ó!\"",
    "Un golfista pega, la bola vuela y todos dicen \"¡oh!\"",
  ],
  "か": [
    "A kicking karate fighter, \"ka!\" (the dot is the flying cap)",
    "Um lutador de caratê dá um chute: \"ká!\" (o pingo é o boné que voa)",
    "Un karateka da una patada: \"¡ka!\" (el punto es la gorra que sale volando)",
  ],
  "き": [
    "A key with two teeth: the key opens the door, \"kee\"",
    "Uma chave com dois dentes: a chave abre a porta, \"qui\"",
    "Una llave con dos dientes: la llave abre la puerta, \"ki\"",
  ],
  "く": [
    "A bird's beak open wide: \"koo-koo!\" like a cuckoo",
    "Um bico de pássaro aberto: \"cu-cu!\" como o cuco",
    "Un pico de pájaro abierto: \"¡cu-cú!\" como el cuco",
  ],
  "け": [
    "A keg of beer with a tap on the side: \"ke!\"",
    "Um barril de chope com a torneira ao lado: \"quê?\"",
    "Un barril de cerveza con el grifo al lado: \"¡qué!\"",
  ],
  "こ": [
    "Two worms lying one above the other: \"ko!\"",
    "Duas minhocas deitadas uma sobre a outra: \"co!\"",
    "Dos lombrices tumbadas una sobre otra: \"¡ko!\"",
  ],
  "さ": [
    "A samurai bowing with a sword: \"sa!\"",
    "Um samurai faz reverência com a espada: \"sá!\"",
    "Un samurái hace una reverencia con la espada: \"¡sa!\"",
  ],
  "し": [
    "A fishing hook: \"she\" caught a fish, \"shee!\"",
    "Um anzol de pesca: \"xi!\", silêncio, pegou um peixe",
    "Un anzuelo de pesca: \"¡shh!\" silencio, picó un pez",
  ],
  "す": [
    "A swing hanging from a branch: \"soo!\", it swoops",
    "Um balanço pendurado num galho: \"su!\", ele sobe e desce",
    "Un columpio colgado de una rama: \"¡su!\", sube y baja",
  ],
  "せ": [
    "A man in a hat says \"say!\" to a friend",
    "Um homem de chapéu diz \"sê!\" para um amigo",
    "Un hombre con sombrero dice \"¡sé!\" a un amigo",
  ],
  "そ": [
    "A zigzag like a lightning bolt: \"so!\" it strikes",
    "Um zigue-zague de raio: \"só!\", ele cai",
    "Un zigzag como un rayo: \"¡so!\", cae",
  ],
  "た": [
    "A \"t\" with an \"a\" next to it: \"ta!\" like TA-DA",
    "Um \"t\" com um \"a\" ao lado: \"tá!\" de \"tá-dá!\"",
    "Una \"t\" con una \"a\" al lado: \"¡ta!\" de \"¡ta-chán!\"",
  ],
  "ち": [
    "A number 5 with a tail: \"chee!\", five cheese",
    "Um número 5 com rabinho: \"tchi!\", cinco queijos",
    "Un número 5 con colita: \"¡chi!\", cinco quesos",
  ],
  "つ": [
    "A wave curling over: \"tsu-nami!\"",
    "Uma onda se enrolando: \"tsu-nami!\"",
    "Una ola que se enrolla: \"¡tsu-nami!\"",
  ],
  "て": [
    "A hand held out, palm up: \"teh\", teh, take it!",
    "Uma mão estendida: \"tê\", tome aqui!",
    "Una mano estirada: \"te\", ¡toma!",
  ],
  "と": [
    "A toe with a splinter stuck in it: \"to!\"",
    "Um dedo do pé com uma farpa: \"tô!\" (ai)",
    "Un dedo del pie con una astilla: \"¡to!\"",
  ],
  "な": [
    "A nun kneeling to pray, a cross at her side: \"na!\", she naps",
    "Uma freira ajoelhada rezando, com uma cruz ao lado: \"ná!\", ela cochila",
    "Una monja arrodillada rezando, con una cruz al lado: \"¡na!\", echa una siesta",
  ],
  "に": [
    "A knee and two shin bars: \"nee\", knee!",
    "Um joelho e dois ossos: \"ni\", joelho!",
    "Una rodilla y dos huesos: \"ni\", ¡rodilla!",
  ],
  "ぬ": [
    "Noodles tangled in a loop: \"nu!\"",
    "Macarrão enrolado numa argola: \"nu!\"",
    "Fideos enredados en un aro: \"¡nu!\"",
  ],
  "ね": [
    "A cat curled up with its tail: \"neh\", nighty-night",
    "Um gato enrolado com o rabo: \"nê\", \"nê?\" (nenê)",
    "Un gato enroscado con su cola: \"ne\", \"¡nene!\"",
  ],
  "の": [
    "A \"no\" sign, a circle going around: \"no!\"",
    "Um sinal de \"não\", um círculo girando: \"nô!\"",
    "Una señal de \"no\", un círculo que gira: \"¡no!\"",
  ],
  "は": [
    "A man laughing: \"ha ha ha!\"",
    "Um homem rindo: \"ha ha ha!\"",
    "Un hombre riendo: \"¡ja ja ja!\"",
  ],
  "ひ": [
    "A sly smirk: \"hee hee!\", a little giggle",
    "Um sorriso de canto: \"hi-hi!\", uma risadinha",
    "Una sonrisa de lado: \"¡ji, ji!\", una risita",
  ],
  "ふ": [
    "Mount Fuji with snow, three paths: \"foo\"",
    "O Monte Fuji com neve: \"fu\"",
    "El Monte Fuji con nieve: \"fu\"",
  ],
  "へ": [
    "A mountain: you say \"heh\" going up",
    "Uma montanha: \"hê\", você sobe",
    "Una montaña: dices \"je\" al subir",
  ],
  "ほ": [
    "Like は (ha) with one more bar: Santa laughs \"ho ho ho!\"",
    "Parece は com mais um traço: o Papai Noel ri \"ô-ô-ô!\"",
    "Como は pero con un trazo más: Papá Noel ríe \"¡jo, jo, jo!\"",
  ],
  "ま": [
    "A mama with a cross: \"ma!\"",
    "Uma mamãe: \"ma!\", cruz e laço",
    "Una mamá con una cruz: \"¡ma!\"",
  ],
  "み": [
    "The number 21: \"mee\", me!",
    "O número 21: \"mi\", eu!",
    "El número 21: \"mi\", ¡yo!",
  ],
  "む": [
    "A cow, mooo!: \"moo\", the dot is a tail",
    "Uma vaca: \"mu\", \"muuu!\"",
    "Una vaca: \"mu\", \"¡muuu!\"",
  ],
  "め": [
    "An eye with lashes: \"meh\", \"me\", I see",
    "Um olho com cílios: \"mê\", \"meu olho\"",
    "Un ojo con pestañas: \"me\", \"mi ojo\"",
  ],
  "も": [
    "A fishing rod and a bobber: \"mo!\" more fish",
    "Uma vara de pesca com boia: \"mo!\", mais peixe",
    "Una caña con boya: \"¡mo!\", más pescado",
  ],
  "や": [
    "A yak with horns: \"yah!\"",
    "Um iaque com chifres: \"iá!\"",
    "Un yak con cuernos: \"¡ya!\"",
  ],
  "ゆ": [
    "A fish in a net: \"you!\", you caught one",
    "Um peixe na rede: \"iu!\", pegou um!",
    "Un pez en la red: \"¡yu!\", ¡cazaste uno!",
  ],
  "よ": [
    "A yoga pose, a person holding a pose: \"yo!\"",
    "Uma pessoa fazendo ioga: \"iô!\"",
    "Una persona haciendo yoga: \"¡yo!\"",
  ],
  "ら": [
    "A rabbit ear: \"ra!\" the rabbit runs",
    "Uma orelha de coelho: \"rá!\", ele corre",
    "Una oreja de conejo: \"¡ra!\", corre",
  ],
  "り": [
    "Two reeds by a river: \"ree\"",
    "Dois juncos à beira do rio: \"ri\"",
    "Dos juncos junto al río: \"ri\"",
  ],
  "る": [
    "A road with a loop: \"roo\", a route that circles",
    "Uma estrada com laço: \"ru\", uma rua que dá voltas",
    "Un camino con un lazo: \"ru\", una ruta que da vueltas",
  ],
  "れ": [
    "Someone resting with one leg stretched back: \"reh\", a rest",
    "Alguém descansa com a perna esticada para trás: \"rê\", repouso",
    "Alguien descansa con la pierna estirada hacia atrás: \"re\", reposo",
  ],
  "ろ": [
    "A road with one bend: \"ro\"",
    "Uma estrada com uma curva: \"ro\"",
    "Un camino con una curva: \"ro\"",
  ],
  "わ": [
    "A person diving into a wave: \"wa!\"",
    "Uma pessoa mergulha numa onda: \"uá!\"",
    "Una persona se lanza a una ola: \"¡gua!\"",
  ],
  "を": [
    "A person dancing: \"wo\", used almost only as a particle",
    "Uma pessoa dançando: \"ó\", usado quase só como partícula",
    "Una persona bailando: \"o\", casi solo como partícula",
  ],
  "ん": [
    "An \"h\" fallen over: \"n\", the sound of \"hmm\"",
    "Um \"h\" inclinado: \"n\", o som de \"hmm\"",
    "Una \"h\" inclinada: \"n\", el sonido de \"hmm\"",
  ],
  "ア": [
    "An axe with a long handle: \"ah!\", the woodcutter grunts",
    "Um machado de cabo longo: \"á!\", o lenhador solta um grunhido",
    "Un hacha de mango largo: \"¡ah!\", el leñador gruñe",
  ],
  "イ": [
    "An eel leaning on a stick: \"ee\"",
    "Uma enguia apoiada num bastão: \"i\"",
    "Una anguila apoyada en un bastón: \"i\"",
  ],
  "ウ": [
    "A dot above a hat: a UFO lands, \"oo!\"",
    "Um ponto sobre um chapéu: um OVNI pousa, \"u!\"",
    "Un punto sobre un sombrero: aterriza un ovni, \"¡u!\"",
  ],
  "エ": [
    "A steel beam like a capital I: \"eh\", it holds up an elevator",
    "Uma viga de aço como um I: \"é\", sustenta um elevador",
    "Una viga de acero como una I: \"e\", sostiene un ascensor",
  ],
  "オ": [
    "A tree with one long branch: \"oh\", an old oak",
    "Uma árvore de galho comprido: \"ó\", um velho carvalho",
    "Un árbol de rama larga: \"o\", un viejo roble",
  ],
  "カ": [
    "Like か (ka) without the dot: a karate chop, \"ka!\"",
    "Como か sem o pingo: um golpe de caratê, \"cá!\"",
    "Como か sin el punto: un golpe de karate, \"¡ka!\"",
  ],
  "キ": [
    "A key with three teeth: \"kee\"",
    "Uma chave com três dentes: \"qui\"",
    "Una llave con tres dientes: \"ki\"",
  ],
  "ク": [
    "A cuckoo's beak, open: \"koo-koo!\"",
    "O bico aberto do cuco: \"cu-cu!\"",
    "El pico abierto del cuco: \"¡cu-cú!\"",
  ],
  "ケ": [
    "A K with its tail curled: \"keh\"",
    "Um K com o rabo enrolado: \"quê\"",
    "Una K con la cola enrollada: \"ke\"",
  ],
  "コ": [
    "The corner of a room: \"ko\"",
    "O canto de uma sala: \"co\"",
    "La esquina de una sala: \"ko\"",
  ],
  "サ": [
    "A fence with three posts: \"sa!\", a saw cuts a post",
    "Uma cerca com três postes: \"sá!\", uma serra corta um poste",
    "Una valla con tres postes: \"¡sa!\", una sierra corta un poste",
  ],
  "シ": [
    "A smiling face, two eyes and a smile: \"shee!\"",
    "Um rosto sorrindo, dois olhos e um sorriso: \"xi!\"",
    "Una cara sonriendo, dos ojos y una sonrisa: \"¡shi!\"",
  ],
  "ス": [
    "A person on a swing: \"su\"",
    "Uma pessoa num balanço: \"su\"",
    "Una persona en un columpio: \"su\"",
  ],
  "セ": [
    "A seven with a hook and a line: \"seh\", set the table",
    "Um sete com gancho e uma linha: \"sê\", ponha a mesa",
    "Un siete con gancho y una línea: \"se\", pon la mesa",
  ],
  "ソ": [
    "Two strokes slanting down like rain: \"so\"",
    "Dois traços inclinados como chuva: \"só\"",
    "Dos trazos inclinados como lluvia: \"so\"",
  ],
  "タ": [
    "A folded taco: \"ta!\"",
    "Um taco dobrado: \"tá!\"",
    "Un taco doblado: \"¡ta!\"",
  ],
  "チ": [
    "A cross with a roof: \"chee\", cheese on a plate",
    "Uma cruz com um teto: \"tchi\", queijo no prato",
    "Una cruz con techo: \"chi\", queso en el plato",
  ],
  "ツ": [
    "Three raindrops falling: \"tsu\"",
    "Três gotas de chuva caindo: \"tsu\"",
    "Tres gotas de lluvia cayendo: \"tsu\"",
  ],
  "テ": [
    "A tent with a flat roof: \"teh\"",
    "Uma barraca de teto reto: \"tê\"",
    "Una carpa de techo plano: \"te\"",
  ],
  "ト": [
    "A totem pole with one branch: \"toh\"",
    "Um totem com um galho: \"tô\"",
    "Un tótem con una rama: \"to\"",
  ],
  "ナ": [
    "A leaning cross: \"na na na!\", a song",
    "Uma cruz inclinada: \"ná ná ná!\", uma canção",
    "Una cruz inclinada: \"¡na, na, na!\", una canción",
  ],
  "ニ": [
    "Two bars, like two knees: \"nee\"",
    "Dois traços, como dois joelhos: \"ni\"",
    "Dos trazos, como dos rodillas: \"ni\"",
  ],
  "ヌ": [
    "Noodles with a hook: \"nu\"",
    "Macarrão com um gancho: \"nu\"",
    "Fideos con un gancho: \"nu\"",
  ],
  "ネ": [
    "A net hanging from a pole: \"neh\"",
    "Uma rede pendurada num poste: \"né\"",
    "Una red colgada de un poste: \"ne\"",
  ],
  "ノ": [
    "A single slash: \"no!\", a stroke that says no",
    "Um único risco: \"nô!\", um traço que diz não",
    "Un solo trazo: \"¡no!\", un trazo que dice no",
  ],
  "ハ": [
    "Two legs apart, like a roof: \"ha ha\"",
    "Duas pernas abertas, como um telhado: \"ha ha\"",
    "Dos patas abiertas, como un techo: \"ja, ja\"",
  ],
  "ヒ": [
    "A hook and a bar: \"hee\"",
    "Um gancho e uma barra: \"hi\"",
    "Un gancho y una barra: \"ji\"",
  ],
  "フ": [
    "A flag on a pole: \"foo\"",
    "Uma bandeira num mastro: \"fu\"",
    "Una bandera en un mástil: \"fu\"",
  ],
  "ヘ": [
    "The same as へ: a mountain, \"heh\"",
    "Igual ao へ: uma montanha, \"hê\"",
    "Igual que へ: una montaña, \"je\"",
  ],
  "ホ": [
    "A cross with two drops: Santa laughs, \"ho ho!\"",
    "Uma cruz com dois pingos: o Papai Noel ri, \"ô-ô!\"",
    "Una cruz con dos gotas: Papá Noel ríe, \"¡jo, jo!\"",
  ],
  "マ": [
    "A folded paper hat: \"ma\", for mama",
    "Um chapéu de papel dobrado: \"ma\", para a mamãe",
    "Un sombrero de papel doblado: \"ma\", para mamá",
  ],
  "ミ": [
    "Three stripes: \"mee\", the number 3",
    "Três listras: \"mi\", o número 3",
    "Tres rayas: \"mi\", el número 3",
  ],
  "ム": [
    "A triangle like a horn: \"moo\", the cow",
    "Um triângulo como um chifre: \"mu\", a vaca",
    "Un triángulo como un cuerno: \"mu\", la vaca",
  ],
  "メ": [
    "An X marks the spot: \"meh\"",
    "Um X marca o lugar: \"mê\"",
    "Una X marca el lugar: \"me\"",
  ],
  "モ": [
    "Two bars and a hook, like a mop: \"mo\"",
    "Duas barras e um gancho, como um esfregão: \"mo\"",
    "Dos barras y un gancho, como una fregona: \"mo\"",
  ],
  "ヤ": [
    "A yacht with a flag: \"ya!\"",
    "Um iate com bandeira: \"iá!\"",
    "Un yate con bandera: \"¡ya!\"",
  ],
  "ユ": [
    "A U-turn: \"yoo\", you turn around",
    "Uma curva em U: \"iu\", você dá a volta",
    "Un giro en U: \"yu\", das la vuelta",
  ],
  "ヨ": [
    "A number 3 on its side: \"yo\", a yo-yo",
    "Um número 3 deitado: \"iô\", um ioiô",
    "Un número 3 acostado: \"yo\", un yoyó",
  ],
  "ラ": [
    "A rabbit ear under a roof: \"ra\"",
    "Uma orelha de coelho sob um teto: \"rá\"",
    "Una oreja de conejo bajo un techo: \"ra\"",
  ],
  "リ": [
    "Two reeds standing up: \"ree\"",
    "Dois juncos em pé: \"ri\"",
    "Dos juncos de pie: \"ri\"",
  ],
  "ル": [
    "Two legs running: \"roo\", a rule",
    "Duas pernas correndo: \"ru\", uma régua",
    "Dos piernas corriendo: \"ru\", una regla",
  ],
  "レ": [
    "A check mark: \"reh\", all right",
    "Um sinal de certo: \"rê\", tudo certo",
    "Un visto bueno: \"re\", todo bien",
  ],
  "ロ": [
    "A square: \"ro\", a room",
    "Um quadrado: \"ro\", uma sala",
    "Un cuadrado: \"ro\", una sala",
  ],
  "ワ": [
    "A hat on a wall: \"wa!\"",
    "Um chapéu num muro: \"uá!\"",
    "Un sombrero sobre un muro: \"¡gua!\"",
  ],
  "ヲ": [
    "A dancing person: \"wo\", rarely used",
    "Uma pessoa dançando: \"ó\", pouco usado",
    "Una persona bailando: \"o\", poco usado",
  ],
  "ン": [
    "Like ソ lying down: \"n\"",
    "Como o ソ deitado: \"n\"",
    "Como el ソ acostado: \"n\"",
  ],
};

/// The memory story of [kana] in the language in use, if it has one.
String? storyOf(String kana) {
  final s = _stories[kana];
  if (s == null) return null;
  return switch (KLocale.instance.resolved.languageCode) {
    'pt' => s[1],
    'es' => s[2],
    _ => s[0],
  };
}

/// Whether [kana] has a story.
bool hasStory(String kana) => _stories.containsKey(kana);
