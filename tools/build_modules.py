"""Builds apps/mobile/assets/modules/n5.json from the module definitions below.

Blank markers in a story:  [[word|reading|English gloss|type]]
  type r = pick the reading, k = pick the kanji, m = pick the meaning.
Every kanji used in a story (blank or plain) must belong to the module or an
earlier one; this script refuses to build otherwise.
"""
import json
import pathlib
import re

MODULES = [
    ("numbers", "Numbers & money", "Count things and read prices.", "一二三四五六七八九十百千万円"),
    ("time", "Time", "Hours, days, months and years.", "日月年時間今前後午半毎"),
    ("people", "People", "Family, friends and names.", "人子女男母父友名"),
    ("nature", "Nature & weather", "Mountains, rivers and the sky.", "山川水火木土金天雨気"),
    ("places", "Directions & places", "Up, down, left, right and the compass.", "上下中外右左東西南北国"),
    ("describing", "Describing things", "Big, small, tall, long, white; cars and what.", "大小高長白車電何"),
    ("verbs", "Everyday verbs", "Go, come, eat, see, read, write, talk.", "行来出入見食休聞読書話"),
    ("school", "School & language", "School, teachers, books and Japanese.", "学校先生本語"),
]

# (title, text, translation)
STORIES = {
"numbers": [
("At the shop",
 "きょうは[[二つ|ふたつ|two (things)|r]]のりんごをかいました。りんごは[[一つ|ひとつ|one (thing)|k]][[百円|ひゃくえん|100 yen|m]]です。ぜんぶで[[二百円|にひゃくえん|200 yen|r]]でした。さいふには[[千円|せんえん|1,000 yen|k]]ありました。おつりは[[八百円|はっぴゃくえん|800 yen|m]]です。",
 "Today I bought two apples. An apple is 100 yen each. In all it was 200 yen. I had 1,000 yen in my wallet. The change is 800 yen."),
("Our house",
 "いえにはへやが[[四つ|よっつ|four (things)|r]]あります。まどは[[九つ|ここのつ|nine (things)|k]]です。いすが[[六つ|むっつ|six (things)|m]]あって、つくえは[[二つ|ふたつ|two (things)|k]]です。ほんは[[十|とお|ten (things)|r]]あります。おかねは[[五百円|ごひゃくえん|500 yen|m]]あります。",
 "The house has four rooms. There are nine windows. There are six chairs and two desks. There are ten books. I have 500 yen."),
("The bank",
 "ぎんこうで[[一万円|いちまんえん|10,000 yen|r]]をおろしました。[[三千円|さんぜんえん|3,000 yen|k]]のほんをかいました。のこりは[[七千円|ななせんえん|7,000 yen|m]]です。あしたは[[五千円|ごせんえん|5,000 yen|r]]だけつかいます。そうすると[[二千円|にせんえん|2,000 yen|k]]のこります。そのうち[[千円|せんえん|1,000 yen|m]]はおやつにします。",
 "At the bank I took out 10,000 yen. I bought a 3,000-yen book. 7,000 yen is left. Tomorrow I will use only 5,000 yen. Then 2,000 yen will remain. Of that, 1,000 yen will go on snacks."),
("The bus",
 "ふたりでバスにのりました。ひとり[[百五十円|ひゃくごじゅうえん|150 yen|k]]です。ふたりで[[三百円|さんびゃくえん|300 yen|r]]はらいました。[[五百円|ごひゃくえん|500 yen|m]]だしたので、おつりは[[二百円|にひゃくえん|200 yen|k]]でした。[[八つ|やっつ|eight (things)|r]]めのバスていでおりました。おつりの[[十円|じゅうえん|10 yen|m]]でガムをかいました。",
 "The two of us took the bus. It is 150 yen each. We paid 300 yen for both. I handed over 500 yen, so the change was 200 yen. We got off at the eighth stop. With 10 yen of the change I bought gum."),
("Lucky numbers",
 "ぼくのすきなかずは[[七|なな|seven|r]]です。ともだちは[[八|はち|eight|k]]がすきです。[[九|きゅう|nine|m]]はすきではありません。くじで[[三|さん|three|k]]と[[五|ご|five|r]]と[[四|よん|four|m]]のばんごうをえらびました。",
 "My favorite number is seven. My friend likes eight. I do not like nine. In the lottery I chose the numbers three, five and four."),
],
"time": [
("My day",
 "[[毎日|まいにち|every day|m]]、[[七時|しちじ|seven o'clock|r]]におきます。[[七時半|しちじはん|half past seven|k]]にあさごはんをたべて、午前[[九時|くじ|nine o'clock|r]]にがっこうへいきます。[[午後|ごご|afternoon (p.m.)|k]][[四時|よじ|four o'clock|m]]にうちにかえります。",
 "Every day I get up at seven. At half past seven I eat breakfast, and at nine in the morning I go to school. At four in the afternoon I come home."),
("Dates",
 "[[今日|きょう|today|r]]は[[三月|さんがつ|March|k]]の[[三日|みっか|the 3rd|m]]です。[[五日|いつか|the 5th|r]]にともだちのたんじょうびがあります。[[十日|とおか|the 10th|k]]はやすみです。[[今月|こんげつ|this month|m]]はいそがしいです。",
 "Today is March 3rd. On the 5th it is my friend's birthday. The 10th is a day off. This month is busy."),
("The year ahead",
 "[[今年|ことし|this year|r]]もあとすこしです。[[毎年|まいとし|every year|k]]、[[十二月|じゅうにがつ|December|r]]に[[十日|とおか|ten days|m]]やすみます。[[一月|いちがつ|January|k]]の[[二日|ふつか|the 2nd|m]]まで、うちにいます。",
 "This year is almost over. Every year I take ten days off in December. I stay home until January 2nd."),
("Meeting a friend",
 "ともだちとあうのは[[午後|ごご|afternoon|r]][[一時|いちじ|one o'clock|k]]です。[[一時間|いちじかん|one hour|m]]前にうちをでました。[[二時|にじ|two o'clock|r]]の[[前|まえ|before|k]]におわりました。そのあと[[四時|よじ|four o'clock|m]]までおしゃべりしました。",
 "We are meeting at one in the afternoon. I left home an hour before. It ended before two o'clock. After that we chatted until four."),
("Study time",
 "[[今|いま|now|r]]は[[九時半|くじはん|half past nine|k]]です。[[毎日|まいにち|every day|r]]このじかんにべんきょうします。[[二時間|にじかん|two hours|m]]やって、[[十一時半|じゅういちじはん|half past eleven|k]]にねます。[[半年|はんとし|half a year|m]]つづけるつもりです。",
 "It is half past nine now. Every day I study at this time. I do two hours and go to bed at half past eleven. I plan to keep it up for half a year."),
],
"people": [
("My family",
 "うちは[[五人|ごにん|five people|r]]かぞくです。[[父|ちち|father|k]]と[[母|はは|mother|r]]、そして[[女の子|おんなのこ|girl|m]]がふたり、[[男の子|おとこのこ|boy|k]]がひとりいます。みんなちがう[[名前|なまえ|name|m]]です。",
 "My family has five people. There are my father and mother, and two girls and one boy. Everyone has a different name."),
("A new friend",
 "[[今日|きょう|today|r]]、あたらしい[[友だち|ともだち|friend|k]]ができました。[[女の人|おんなのひと|woman|m]]で、[[名前|なまえ|name|k]]はハナです。[[二人|ふたり|two people|r]]で[[午後|ごご|afternoon|m]]までおしゃべりしました。",
 "Today I made a new friend. She is a woman and her name is Hana. The two of us chatted until the afternoon."),
("Mother and father",
 "[[母|はは|mother|r]]は[[毎日|まいにち|every day|m]]、はやくおきます。[[父|ちち|father|k]]は[[九時|くじ|nine o'clock|r]]にでかけます。[[子ども|こども|child|k]]のわたしは[[八時半|はちじはん|half past eight|m]]にがっこうへいきます。",
 "My mother gets up early every day. My father leaves at nine. I, the child, go to school at half past eight."),
("Introducing myself",
 "わたしの[[名前|なまえ|name|r]]はケンです。[[男|おとこ|male|k]]の[[子|こ|child|m]]で、[[十人|じゅうにん|ten people|r]]のクラスにいます。[[友|とも|friend|k]]がたくさんいて、[[毎日|まいにち|every day|m]]たのしいです。",
 "My name is Ken. I am a boy, in a class of ten people. I have lots of friends and every day is fun."),
("Who is it?",
 "[[一人|ひとり|one person|r]]の[[女の人|おんなのひと|woman|k]]がいます。[[男の人|おとこのひと|man|m]]も[[二人|ふたり|two people|r]]います。あのおんなのひとは[[母|はは|my mother|k]]で、[[子ども|こども|child|m]]をむかえにきました。",
 "There is one woman. There are also two men. That woman is my mother, who came to pick up her child."),
],
"nature": [
("Rainy weather",
 "[[今日|きょう|today|r]]の[[天気|てんき|weather|k]]は[[雨|あめ|rain|m]]です。[[山|やま|mountain|k]]はくもでみえません。[[水|みず|water|r]]のおとがします。[[川|かわ|river|m]]がふえました。",
 "Today's weather is rain. The mountain cannot be seen for the clouds. I hear the sound of water. The river has risen."),
("Picnic",
 "[[山|やま|mountain|r]]へピクニックにいきました。[[川|かわ|river|k]]のそばで[[火|ひ|fire|m]]をつけました。[[水|みず|water|r]]をのんで、[[木|き|tree|k]]のかげでやすみました。[[天気|てんき|weather|m]]がよくて、さいこうでした。",
 "We went on a picnic to the mountain. By the river we lit a fire. We drank water and rested in the shade of a tree. The weather was good and it was perfect."),
("The gold mountain",
 "むかし、[[山|やま|mountain|k]]の[[土|つち|soil|r]]のなかから[[金|きん|gold|m]]がでました。むらのひとは[[お金|おかね|money|k]]がたくさんできました。でも[[水|みず|water|r]]がなくなり、[[火|ひ|fire|m]]もきえました。",
 "Long ago, gold came out of the soil of the mountain. The villagers got a lot of money. But the water ran out and the fire went out too."),
("A rainy day",
 "[[雨|あめ|rain|r]]のひ、[[母|はは|mother|k]]と[[川|かわ|river|m]]のそばをあるきました。[[水|みず|water|k]]がたくさんながれていました。[[天気|てんき|weather|r]]よほうでは[[毎日|まいにち|every day|m]]雨だそうです。",
 "On a rainy day I walked by the river with my mother. A lot of water was flowing. The forecast says it will rain every day."),
("Five things",
 "[[木|き|tree|k]]、[[火|ひ|fire|r]]、[[土|つち|earth|m]]、[[金|かね|money|r]]、[[水|みず|water|k]]。これはむかしの人がかんがえた五つのもののなまえです。今日は[[天気|てんき|weather|m]]がいいので、そとでべんきょうします。",
 "Tree, fire, earth, metal, water. These are the names of five things people thought of long ago. The weather is nice today, so I will study outside."),
],
"places": [
("Where is it?",
 "つくえの[[上|うえ|above|k]]にほんがあります。いすの[[下|した|below|r]]にかばんがあります。[[右|みぎ|right|m]]のまどからやまが、[[左|ひだり|left|k]]のまどからかわがみえます。[[中|なか|inside|r]]はあたたかく、[[外|そと|outside|m]]はさむいです。",
 "There is a book on the desk. There is a bag under the chair. From the right window I see a mountain, from the left one a river. It is warm inside and cold outside."),
("The compass",
 "ちずでは[[北|きた|north|r]]がうえ、[[南|みなみ|south|k]]がしたです。[[東|ひがし|east|m]]はみぎ、[[西|にし|west|r]]はひだりです。[[右|みぎ|right|k]]にまがると[[左|ひだり|left|m]]にえきがあります。",
 "On a map north is up and south is down. East is right and west is left. If you turn right, the station is on the left."),
("Countries",
 "わたしの[[国|くに|country|k]]は[[南|みなみ|south|m]]にあります。となりの[[中国|ちゅうごく|China|r]]は[[北|きた|north|k]]です。[[外国|がいこく|foreign country|m]]へは[[毎年|まいとし|every year|r]]いきます。",
 "My country is in the south. Neighboring China is in the north. I go abroad every year."),
("At the park",
 "こうえんの[[中|なか|inside|k]]に[[木|き|tree|r]]があります。木の[[下|した|under|m]]に[[女の子|おんなのこ|girl|k]]がいます。[[右|みぎ|right|r]]には[[男の子|おとこのこ|boy|m]]が、上にはとりがいます。",
 "Inside the park there is a tree. Under the tree is a girl. To the right is a boy, and above there is a bird."),
("Across the country",
 "[[東|ひがし|east|r]]から[[西|にし|west|k]]まで、ひとつの[[国|くに|country|m]]をバスでよこぎります。[[北|きた|north|r]]は[[雨|あめ|rain|k]]でしたが、[[南|みなみ|south|m]]はいい天気でした。",
 "From east to west we cross one country by bus. The north had rain, but the south had good weather."),
],
"describing": [
("My town",
 "わたしのまちには[[大きい|おおきい|big|r]]こうえんがあります。[[小さい|ちいさい|small|k]]みせもあります。[[高い|たかい|tall|m]]ビルのよこに[[長い|ながい|long|r]]みちがあり、[[白い|しろい|white|k]]いえがあります。[[車|くるま|car|m]]はすくないです。",
 "My town has a big park. There are also small shops. Next to the tall building there is a long road and a white house. There are few cars."),
("Shopping",
 "[[何|なに|what|r]]をかいますか。[[小さい|ちいさい|small|k]][[白い|しろい|white|m]]かばんがほしいです。[[何円|なんえん|how many yen|r]]ですか。[[高い|たかい|expensive|k]]ですね。[[大きい|おおきい|big|m]]のは五千円です。",
 "What will you buy? I want a small white bag. How many yen is it? That is expensive. The big one is 5,000 yen."),
("The train",
 "あさ、[[電車|でんしゃ|train|r]]にのります。[[何時|なんじ|what time|k]]ですか。[[八時|はちじ|eight o'clock|r]]です。[[車|くるま|car|m]]よりはやいです。[[長い|ながい|long|k]]えきのなまえをおぼえました。[[電気|でんき|electricity|m]]でうごきます。",
 "In the morning I take the train. What time is it? Eight o'clock. It is faster than a car. I learned the long station name. It runs on electricity."),
("Dog and cat",
 "[[大きい|おおきい|big|r]]いぬと[[小さい|ちいさい|small|k]]ねこがいます。いぬは[[白い|しろい|white|m]]いろで、ねこはくろです。[[長い|ながい|long|r]]みちをいっしょにさんぽします。[[何|なに|what|k]]をしているのか、[[毎日|まいにち|every day|m]]いっしょにあるきます。",
 "There is a big dog and a small cat. The dog is white and the cat is black. They stroll along a long road together. Whatever they are up to, they walk together every day."),
("A drive",
 "[[車|くるま|car|r]]で[[高い|たかい|high|k]][[山|やま|mountain|m]]にきました。みちは[[長い|ながい|long|r]]でした。[[何|なに|what|k]]もない[[白い|しろい|white|m]]いえがありました。",
 "We came to a high mountain by car. The road was long. There was a white house with nothing around it."),
],
"verbs": [
("My morning",
 "[[毎日|まいにち|every day|m]]、あさ[[七時|しちじ|seven o'clock|r]]にあさごはんを[[食べます|たべます|eat|k]]。そのあと[[出かけます|でかけます|go out|r]]。[[電車|でんしゃ|train|m]]にのって、ほんを[[読みます|よみます|read|k]]。",
 "Every day I eat breakfast at seven. After that I go out. On the train I read a book."),
("A visitor",
 "[[友だち|ともだち|friend|r]]があしたうちに[[来ます|きます|come|k]]。二人でおひるごはんを[[食べて|たべて|eat and|m]]、いっしょにテレビを[[見ます|みます|watch|k]]。[[午後|ごご|afternoon|r]]は[[休みます|やすみます|rest|m]]。",
 "A friend is coming to my place tomorrow. We will eat lunch together and watch TV. In the afternoon we will rest."),
("Writing and talking",
 "ともだちにメールを[[書きます|かきます|write|r]]。[[電話|でんわ|phone call|k]]で[[話す|はなす|talk|m]]のはにがてです。でも[[聞く|きく|listen|r]]のはすきです。[[毎日|まいにち|every day|k]]すこし[[読んで|よんで|read and|m]]、書いているうちに、じょうずになりました。",
 "I write emails to my friends. Talking on the phone is hard for me. But I like listening. By reading and writing a little every day, I got better."),
("A mountain trip",
 "あした、山へ[[行きます|いきます|go|r]]。[[電車|でんしゃ|train|m]]で[[七時|しちじ|seven o'clock|r]]に[[出ます|でます|leave|k]]。[[高い|たかい|tall|m]]山のうえで[[休みます|やすみます|rest|k]]。",
 "Tomorrow I am going to the mountain. I leave by train at seven. I will rest at the top of the tall mountain."),
("In the shop",
 "みせに[[入ります|はいります|enter|r]]。[[白い|しろい|white|k]]かばんを[[見ます|みます|look at|m]]。[[何円|なんえん|how many yen|r]]か[[聞きます|ききます|ask|k]]。[[高い|たかい|expensive|m]]ので、なにもかわずに出ました。",
 "I enter the shop. I look at a white bag. I ask how many yen it is. It is expensive, so I leave without buying anything."),
],
"school": [
("My school",
 "わたしは[[学校|がっこう|school|r]]に[[毎日|まいにち|every day|m]][[行きます|いきます|go|k]]。[[先生|せんせい|teacher|r]]は[[女の人|おんなのひと|woman|m]]で、[[名前|なまえ|name|k]]はサキです。",
 "I go to school every day. The teacher is a woman and her name is Saki."),
("Japanese class",
 "[[日本語|にほんご|Japanese|r]]のじゅぎょうです。[[先生|せんせい|teacher|k]]が[[話します|はなします|speak|m]]。[[学生|がくせい|student|r]]は[[聞いて|きいて|listen|k]]、[[本|ほん|book|m]]を読みます。",
 "It is Japanese class. The teacher speaks. The students listen and read their books."),
("The library",
 "学校のとしょかんには[[本|ほん|book|r]]がたくさんあります。[[毎日|まいにち|every day|m]][[午後|ごご|afternoon|k]]に[[来て|きて|come|r]]、[[二時間|にじかん|two hours|m]][[読みます|よみます|read|k]]。",
 "The school library has lots of books. Every afternoon I come and read for two hours."),
("Test day",
 "[[今日|きょう|today|k]]は[[日本語|にほんご|Japanese|r]]のテストです。[[先生|せんせい|teacher|m]]が[[書いた|かいた|wrote|k]]もんだいを[[読んで|よんで|read and|m]]、[[学生|がくせい|student|r]]はみんなしずかです。",
 "Today is the Japanese test. The students read the questions the teacher wrote, and everyone is quiet."),
("School years",
 "[[小学校|しょうがっこう|elementary school|r]]の[[一年生|いちねんせい|first-year student|k]]は、毎日[[先生|せんせい|teacher|r]]の[[話|はなし|story|m]]を[[聞きます|ききます|listen|k]]。[[中学校|ちゅうがっこう|junior high school|m]]になると、もっとべんきょうします。",
 "First-graders in elementary school listen to the teacher's stories every day. In junior high school they study more."),
],
}

BLANK = re.compile(r"\[\[([^|\]]+)\|([^|\]]+)\|([^|\]]+)\|([rkm])\]\]")


def is_kanji(ch):
    return "一" <= ch <= "鿿" or ch == "々"


HERE = pathlib.Path(__file__).parent
LANGS = ["en", "pt", "es", "zh", "hi", "ar"]


def rows(name):
    text = (HERE / "content/curated" / name).read_text(encoding="utf-8")
    return [l for l in text.splitlines() if l and not l.startswith("#")]


def glossary(errors):
    """(word, reading) -> meanings; the first line of a pair wins."""
    out = {}
    for line in rows("glossary.txt"):
        cells = line.split("|")
        if len(cells) != 2 + len(LANGS) or not all(cells):
            errors.append(f"glossary: bad line {line}")
            continue
        out.setdefault((cells[0], cells[1]), dict(zip(LANGS, cells[2:])))
    return out


def main():
    allowed = set()
    out = []
    errors = []
    splits = iter(rows("story_words.txt"))
    words = glossary(errors)
    known = {w for w, _ in words}
    used = set()
    for mid, name, blurb, kanji in MODULES:
        allowed.update(kanji)
        stories = STORIES[mid]
        if len(stories) != 5:
            errors.append(f"{mid}: {len(stories)} stories, expected 5")
        split = []
        for i, (title, text, trans) in enumerate(stories, 1):
            blanks = BLANK.findall(text)
            if len(blanks) != 6:
                errors.append(f"{mid} #{i}: {len(blanks)} blanks, expected 6")
            plain = BLANK.sub(lambda m: m.group(1), text)
            for ch in plain:
                if is_kanji(ch) and ch not in allowed:
                    errors.append(f"{mid} #{i}: kanji {ch} is not unlocked yet")
            if "[[" in BLANK.sub("", text):
                errors.append(f"{mid} #{i}: malformed marker")
            tokens = next(splits, "").split()
            if "".join(tokens) != BLANK.sub(lambda m: f"[{m.group(1)}]", text):
                errors.append(f"{mid} #{i}: story_words.txt does not match")
            for tok in tokens:
                if tok[0] == "[" or tok in "。、":
                    continue
                if tok not in known:
                    errors.append(f"{mid} #{i}: no glossary entry for {tok}")
                used.update(k for k in words if k[0] == tok)
            split.append(tokens)
            for word, reading, gloss, t in blanks:
                if (word, reading) not in words:
                    errors.append(f"{mid} #{i}: no glossary entry for {word}")
                used.add((word, reading))
                if t == "k" and word in reading:
                    errors.append(f"{mid} #{i}: kanji blank {word} has no kanji")
        out.append({
            "id": mid, "name": name, "blurb": blurb, "kanji": list(kanji),
            "stories": [
                {"title": t, "text": x, "translation": y,
                 "words": [w for w in line if w[0] != "["]}
                for (t, x, y), line in zip(stories, split)],
        })
    n5 = set(
        c for c in json.dumps(json.load(open(
            pathlib.Path(__file__).parent.parent / "apps/mobile/assets/kanji/n5.json")),
            ensure_ascii=False) if False
    )
    kan = [k["kanji"] for k in json.load(open(
        pathlib.Path(__file__).parent.parent / "apps/mobile/assets/kanji/n5.json"))]
    mine = "".join(m[3] for m in MODULES)
    if sorted(kan) != sorted(mine) or len(set(mine)) != len(mine):
        errors.append(f"module kanji do not match N5 exactly: missing {set(kan)-set(mine)}, extra {set(mine)-set(kan)}")
    if errors:
        print("\n".join(errors))
        raise SystemExit(1)
    dest = pathlib.Path(__file__).parent.parent / "apps/mobile/assets/modules/n5.json"
    dest.write_text(json.dumps({"level": "N5", "passMark": 5, "modules": out}, ensure_ascii=False, indent=1), encoding="utf-8")
    (dest.parent / "n5_glossary.json").write_text(json.dumps(
        [[w, r, m] for (w, r), m in words.items() if (w, r) in used],
        ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    print(f"ok: {len(used)} words")
    print(f"ok: {len(out)} modules, {sum(len(m['stories']) for m in out)} stories -> {dest}")


main()
