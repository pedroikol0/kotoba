// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get levelBeginner => 'शुरुआती';

  @override
  String get levelElementary => 'प्रारंभिक';

  @override
  String get levelIntermediate => 'मध्यम';

  @override
  String get levelPreAdvanced => 'उन्नत से पहले';

  @override
  String get levelAdvanced => 'उन्नत';

  @override
  String get shelves => 'अलमारियाँ';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get credits => 'श्रेय';

  @override
  String get slowAndSteady => 'धीरे-धीरे, लगातार।';

  @override
  String get tagline => 'सीखें। जापानी।';

  @override
  String get today => 'आज';

  @override
  String get reviewsDueNewKanji => 'दोहराव बाकी  +  नए कांजी';

  @override
  String get startSession => 'सत्र शुरू करें';

  @override
  String get allDoneToday => 'आज का काम पूरा';

  @override
  String allDoneNext(String when) {
    return 'पूरा  ·  अगला $when';
  }

  @override
  String get seen => 'देखे';

  @override
  String get known => 'याद';

  @override
  String get reviews => 'दोहराव';

  @override
  String get weekMon => 'सोम';

  @override
  String get weekTue => 'मंगल';

  @override
  String get weekWed => 'बुध';

  @override
  String get weekThu => 'गुरु';

  @override
  String get weekFri => 'शुक्र';

  @override
  String get weekSat => 'शनि';

  @override
  String get weekSun => 'रवि';

  @override
  String daysInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन लगातार',
      one: 'दिन लगातार',
    );
    return '$_temp0';
  }

  @override
  String get missedDayForgiven => 'एक दिन छूटना माफ़ है।';

  @override
  String get kanjiOfTheDay => 'आज का कांजी';

  @override
  String strokeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n स्ट्रोक',
      one: '1 स्ट्रोक',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'जल्द आ रहा है';

  @override
  String jlptLevel(String level) {
    return 'JLPT $level';
  }

  @override
  String get undoLastAnswer => 'पिछला उत्तर वापस लें';

  @override
  String get gestureHint => '↑ छोड़ें   ↓ पूर्ववत';

  @override
  String get swipeToAnswer => 'कार्ड खींचें';

  @override
  String get phaseNew => 'नया';

  @override
  String get phaseLearning => 'सीख रहे';

  @override
  String get phaseReview => 'दोहराव';

  @override
  String get phaseRelearning => 'फिर से सीख रहे';

  @override
  String get nothingDue => 'कुछ बाकी नहीं';

  @override
  String get sessionComplete => 'सत्र पूरा';

  @override
  String get answersLabel => 'उत्तर';

  @override
  String answeredSummary(int n, int newCount) {
    String _temp0 = intl.Intl.pluralLogic(
      newCount,
      locale: localeName,
      other: ' · $newCount नए',
      zero: '',
    );
    return '$n$_temp0';
  }

  @override
  String get nextLabel => 'अगला';

  @override
  String get nothingScheduled => 'कुछ तय नहीं';

  @override
  String get backToShelves => 'अलमारियों पर लौटें';

  @override
  String remainingLeft(int n) {
    return '$n बाकी';
  }

  @override
  String lockedPassQuiz(String name) {
    return 'और कांजी खोलने के लिए “$name” क्विज़ पास करें।';
  }

  @override
  String get tapToReveal => 'पलटने के लिए छुएँ';

  @override
  String get detailsAndStrokeOrder => 'विवरण और स्ट्रोक क्रम';

  @override
  String get labelOn => 'ऑन';

  @override
  String get labelKun => 'कुन';

  @override
  String get strokesLabel => 'स्ट्रोक';

  @override
  String get wordLabel => 'शब्द';

  @override
  String get ratingAgain => 'फिर से';

  @override
  String get ratingGood => 'अच्छा';

  @override
  String get listen => 'सुनें';

  @override
  String get flipCard => 'कार्ड पलटें';

  @override
  String get skipCard => 'कार्ड छोड़ें';

  @override
  String get undoAnswer => 'वापस';

  @override
  String cardFrontLabel(String kanji) {
    return '$kanji का कार्ड। उत्तर देखने के लिए दो बार छुएँ।';
  }

  @override
  String durMinutes(String n) {
    return '$n मिनट';
  }

  @override
  String durHours(String n) {
    return '$n घंटे';
  }

  @override
  String durDays(String n) {
    return '$n दिन';
  }

  @override
  String durMonths(String n) {
    return '$n माह';
  }

  @override
  String durYears(String n) {
    return '$n वर्ष';
  }

  @override
  String get whenNow => 'अभी';

  @override
  String whenInMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मिनट में',
      one: '1 मिनट में',
    );
    return '$_temp0';
  }

  @override
  String whenTodayAt(String time) {
    return 'आज $time बजे';
  }

  @override
  String get whenTomorrow => 'कल';

  @override
  String whenInDays(int n) {
    return '$n दिन में';
  }

  @override
  String get sectionMeanings => 'अर्थ';

  @override
  String get sectionReadings => 'उच्चारण';

  @override
  String get sectionCommonWords => 'आम शब्द';

  @override
  String get sectionExamples => 'उदाहरण';

  @override
  String get tapKanjiHint =>
      'किसी भी कांजी को छूकर उसका उच्चारण और अर्थ देखें।';

  @override
  String get sectionStrokeOrder => 'स्ट्रोक क्रम';

  @override
  String get infoRadical => 'मूलांश';

  @override
  String get infoCode => 'कोड';

  @override
  String get onyomi => 'ऑन\'योमी';

  @override
  String get kunyomi => 'कुन\'योमी';

  @override
  String get noWords => 'कोई शब्द सूचीबद्ध नहीं';

  @override
  String get noExamples => 'कोई उदाहरण सूचीबद्ध नहीं';

  @override
  String get noStrokeData => 'इस कांजी के लिए स्ट्रोक डेटा नहीं है';

  @override
  String tatoebaNumber(String id) {
    return 'Tatoeba #$id';
  }

  @override
  String get replay => 'दोबारा चलाएँ';

  @override
  String get romaji => 'रोमाजी';

  @override
  String get meaningLabel => 'अर्थ';

  @override
  String get usualReadings => 'आम उच्चारण';

  @override
  String readAsPartOf(String word) {
    return '$word के भाग के रूप में पढ़ा जाता है';
  }

  @override
  String get noDataForKanji => 'इस कांजी के लिए कोई डेटा नहीं।';

  @override
  String get modulesTitle => 'मॉड्यूल';

  @override
  String get modulesBlurb =>
      'किसी मॉड्यूल के कांजी सीखें, फिर अगला खोलने के लिए उसका क्विज़ पास करें।';

  @override
  String get testModeBanner => 'टेस्ट मोड · अभी सभी क्विज़ खोलें';

  @override
  String get resetQuizResults => 'क्विज़ परिणाम रीसेट करें';

  @override
  String studyLevelKanji(String level) {
    return '$level कांजी सीखें';
  }

  @override
  String kanjiLearned(int seen, int total) {
    return '$seen / $total कांजी सीखे';
  }

  @override
  String lockedPassFirst(String name) {
    return 'बंद · पहले “$name” पास करें';
  }

  @override
  String learnMoreToUnlock(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'क्विज़ खोलने के लिए $n और कांजी सीखें',
      one: 'क्विज़ खोलने के लिए 1 और कांजी सीखें',
    );
    return '$_temp0';
  }

  @override
  String quizPassed(int best) {
    return 'पास $best/6 · दूसरी कहानी आज़माएँ';
  }

  @override
  String quizBest(int best, int need) {
    return 'सर्वश्रेष्ठ $best/6 · चाहिए $need · फिर आज़माएँ';
  }

  @override
  String quizTake(int need) {
    return 'क्विज़ दें · चाहिए $need/6';
  }

  @override
  String quizTitle(String name) {
    return 'क्विज़ · $name';
  }

  @override
  String get seeResult => 'परिणाम देखें';

  @override
  String get questionRead => 'इसे कैसे पढ़ते हैं?';

  @override
  String get questionWord => 'यह कौन-सा शब्द है?';

  @override
  String get questionMeaning => 'इसका क्या अर्थ है?';

  @override
  String get modulePassed => 'मॉड्यूल पास';

  @override
  String get notYet => 'अभी नहीं';

  @override
  String get lastModuleOfLevel => 'यह इस स्तर का आखिरी मॉड्यूल था।';

  @override
  String get nextModuleOpen => 'अगला मॉड्यूल खुल गया है।';

  @override
  String needToPass(int n) {
    return 'पास होने के लिए $n चाहिए। नीचे की कहानी पढ़ें, फिर नई कहानी से दोबारा कोशिश करें।';
  }

  @override
  String get theStory => 'कहानी';

  @override
  String get theWords => 'शब्द';

  @override
  String get backToModules => 'मॉड्यूल पर लौटें';

  @override
  String get tryNewStory => 'नई कहानी आज़माएँ';

  @override
  String get creditsIntro =>
      'Kippu दूसरों के बनाए खुले डेटा पर टिका है। उन सभी का धन्यवाद।';

  @override
  String get creditsLicenceNote =>
      'CC BY-SA स्रोतों से बनी सामग्री उसी लाइसेंस में रहती है। ऐप का कोड MIT है।';

  @override
  String get creditKanjiWords => 'कांजी और शब्द';

  @override
  String get creditKanjiWordsBody =>
      'Electronic Dictionary Research and Development Group, kanjiapi.dev के माध्यम से।';

  @override
  String get creditStrokeOrder => 'स्ट्रोक क्रम';

  @override
  String get creditStrokeBody => 'Ulrich Apel और योगदानकर्ता।';

  @override
  String get creditSentences => 'उदाहरण वाक्य';

  @override
  String get creditSentencesBody =>
      'वाक्य और अनुवाद Tatoeba के योगदानकर्ताओं ने लिखे हैं। हर वाक्य पर उसका Tatoeba नंबर दिखता है।';

  @override
  String get creditTypeface => 'टाइपफेस';

  @override
  String get creditTypefaceBody => 'Fontworks Inc. और योगदानकर्ता।';

  @override
  String get creditMono => 'मोनोस्पेस्ड फ़ॉन्ट';

  @override
  String get creditMonoBody => 'IBM Corp. और योगदानकर्ता।';

  @override
  String get creditSrs => 'अंतराल पर दोहराव';

  @override
  String get creditSrsBody =>
      'Jarrett Ye और open-spaced-repetition परियोजना का शेड्यूलिंग एल्गोरिद्म, उसके प्रकाशित विवरण से यहाँ दोबारा लागू किया गया।';

  @override
  String get voiceTitle => 'आवाज़';

  @override
  String get voiceHint => 'सुनने और चुनने के लिए किसी एक को छुएँ।';

  @override
  String get noJapaneseVoices => 'इस डिवाइस पर कोई जापानी आवाज़ नहीं मिली।';

  @override
  String get onlineVoice => 'ऑनलाइन आवाज़';

  @override
  String get voiceAutomatic => 'स्वचालित';

  @override
  String get loadErrorTitle => 'कांजी लोड नहीं हो सके';

  @override
  String get loadErrorBody =>
      'अध्ययन डेटा पढ़ते समय कुछ गड़बड़ हुई। फिर कोशिश करें; यदि बार-बार हो तो ऐप बंद करके दोबारा खोलें।';

  @override
  String get tryAgain => 'फिर कोशिश करें';

  @override
  String get sectionLook => 'रूप';

  @override
  String get sectionStudy => 'अध्ययन';

  @override
  String get sectionCard => 'कार्ड';

  @override
  String get sectionData => 'आपका डेटा';

  @override
  String get sectionAbout => 'परिचय';

  @override
  String get language => 'भाषा';

  @override
  String get languageHint =>
      'बटन, मेनू, कांजी के अर्थ और N5 मॉड्यूल। उदाहरण वाक्य और N5 से ऊपर के ज़्यादातर शब्द अंग्रेज़ी में रहते हैं।';

  @override
  String get languageSystem => 'सिस्टम';

  @override
  String get theme => 'थीम';

  @override
  String get themePaper => 'पेपर';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeHintPaper => 'सफ़ेद कागज़ पर काली स्याही।';

  @override
  String get themeHintDark =>
      'गहरी शीट पर हल्की स्याही, रात में आँखों के लिए आरामदायक।';

  @override
  String get themeHintSystem =>
      'आपके डिवाइस के अनुसार: दिन में पेपर, रात में डार्क।';

  @override
  String get textSize => 'टेक्स्ट का आकार';

  @override
  String get textSizeHint => 'ऐप के सारे टेक्स्ट को बड़ा या छोटा करें।';

  @override
  String get sizeSmall => 'छोटा';

  @override
  String get sizeNormal => 'सामान्य';

  @override
  String get sizeLarge => 'बड़ा';

  @override
  String get sizeHuge => 'बहुत बड़ा';

  @override
  String get newPerDay => 'प्रतिदिन नए कांजी';

  @override
  String get newPerDayHint => 'आप हर दिन कितने कांजी शुरू करते हैं।';

  @override
  String get reviewsPerDay => 'प्रतिदिन दोहराव';

  @override
  String get reviewsPerDayHint =>
      'जो बचता है वह कल के लिए रहता है। दिन भरा हो तो कम नए कांजी आते हैं।';

  @override
  String get limitAll => 'सभी';

  @override
  String get cardOrder => 'कार्ड का क्रम';

  @override
  String get cardOrderHint => 'सत्र किससे शुरू होता है।';

  @override
  String get orderDueFirst => 'पहले दोहराव';

  @override
  String get orderNewFirst => 'पहले नए';

  @override
  String get orderMixed => 'मिश्रित';

  @override
  String get targetMemory => 'लक्ष्य स्मृति';

  @override
  String get targetMemoryHigh =>
      'लगभग सब याद रहेगा, पर दोहराव बहुत ज़्यादा होंगे।';

  @override
  String get targetMemoryMid => 'संतुलित: अनुशंसित सेटिंग।';

  @override
  String get targetMemoryLow => 'कम दोहराव; थोड़ा ज़्यादा भूलेंगे।';

  @override
  String get missedReturns => 'गलत कार्ड कितनी देर में लौटे';

  @override
  String get missedReturnsHint => 'गलत कार्ड के दोबारा आने से पहले के मिनट।';

  @override
  String get autoPlay => 'पलटते ही पढ़कर सुनाएँ';

  @override
  String get autoPlayHint => 'कार्ड पलटते ही उच्चारण सुनाता है।';

  @override
  String get showIntervals => 'अगला दोहराव समय दिखाएँ';

  @override
  String get showIntervalsHint => 'हर उत्तर के नीचे 10 मिनट / 1 दिन / 4 दिन।';

  @override
  String get gestureHints => 'जेस्चर संकेत';

  @override
  String get gestureHintsHint =>
      'कार्ड के नीचे छोड़ें / वापस / पलटें की याद दिलाने वाली पंक्ति।';

  @override
  String get vibration => 'कंपन';

  @override
  String get vibrationHint => 'छूने और स्वाइप करने पर हल्का कंपन।';

  @override
  String get reduceMotion => 'गति कम करें';

  @override
  String get reduceMotionHint => 'कार्ड तुरंत पलटता है।';

  @override
  String get choose => 'चुनें';

  @override
  String get copy => 'कॉपी';

  @override
  String get paste => 'पेस्ट';

  @override
  String get reset => 'रीसेट';

  @override
  String get erase => 'मिटाएँ';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get restore => 'पुनर्स्थापित करें';

  @override
  String get copyBackup => 'बैकअप कॉपी करें';

  @override
  String get copyBackupHint =>
      'आपकी सारी प्रगति टेक्स्ट के रूप में क्लिपबोर्ड पर रखता है।';

  @override
  String get restoreBackup => 'बैकअप पुनर्स्थापित करें';

  @override
  String get restoreBackupHint =>
      'आपकी प्रगति को कॉपी किए गए बैकअप से बदल देता है।';

  @override
  String get resetSettings => 'सेटिंग्स रीसेट करें';

  @override
  String get resetSettingsHint => 'डिफ़ॉल्ट पर वापस। प्रगति सुरक्षित रहती है।';

  @override
  String get eraseProgress => 'सारी प्रगति मिटाएँ';

  @override
  String get eraseProgressHint =>
      'हर कार्ड, लगातार दिन और क्विज़ परिणाम हटा देता है।';

  @override
  String get backupCopied =>
      'बैकअप कॉपी हो गया। इसे किसी सुरक्षित जगह पेस्ट करें।';

  @override
  String get noBackupOnClipboard => 'क्लिपबोर्ड में कोई Kippu बैकअप नहीं है।';

  @override
  String get restoreTitle => 'यह बैकअप पुनर्स्थापित करें?';

  @override
  String get restoreBody => 'आपकी वर्तमान प्रगति बदल दी जाएगी।';

  @override
  String restoredCards(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कार्ड पुनर्स्थापित हुए।',
      one: '1 कार्ड पुनर्स्थापित हुआ।',
    );
    return '$_temp0';
  }

  @override
  String get resetSettingsTitle => 'सेटिंग्स रीसेट करें?';

  @override
  String get resetSettingsBody => 'हर विकल्प अपने डिफ़ॉल्ट पर लौट जाएगा।';

  @override
  String get settingsWereReset => 'सेटिंग्स रीसेट हो गईं।';

  @override
  String get eraseTitle => 'सारी प्रगति मिटाएँ?';

  @override
  String get eraseBody =>
      'इसे वापस नहीं किया जा सकता। वापस चाहिए तो पहले बैकअप कॉपी करें।';

  @override
  String get progressErased => 'प्रगति मिटा दी गई।';

  @override
  String get designAssets => 'डिज़ाइन एसेट्स';

  @override
  String get designAssetsHint =>
      'कलाकृतियों के लिए लोगो, रंग और कार्ड के हिस्से।';

  @override
  String get open => 'खोलें';

  @override
  String get kanaDojo => 'काना डोजो';

  @override
  String get kanaOptional => 'वैकल्पिक';

  @override
  String kanaMastered(int seen, int total) {
    return '$seen/$total याद';
  }

  @override
  String get hiragana => 'हिरागाना';

  @override
  String get katakana => 'काताकाना';

  @override
  String get kanaDakuten => 'डाकुटेन (が ぱ) शामिल करें';

  @override
  String get timeAttack => 'टाइम अटैक';

  @override
  String get timeAttackBlurb =>
      'हर काना, जितनी जल्दी हो सके। एक गलती पर 5 सेकंड जुड़ते हैं।';

  @override
  String get kanaChartHint =>
      'सुनने के लिए काना पर टैप करें। ▶ से पंक्ति का अभ्यास करें।';

  @override
  String get kanaPracticeRow => 'पंक्ति का अभ्यास';

  @override
  String get kanaStudyHint => 'सुनने के लिए गोले पर टैप करें।';

  @override
  String get kanaStart => 'शुरू करें';

  @override
  String get kanaTap => 'टैप';

  @override
  String get kanaType => 'टाइप';

  @override
  String get kanaTypeHint => 'उच्चारण लिखें';

  @override
  String get kanaPickOne => 'कम से कम एक चुनें।';

  @override
  String get kanaNoBest => 'अभी कोई रिकॉर्ड नहीं।';

  @override
  String kanaBest(String time) {
    return 'सर्वश्रेष्ठ: $time';
  }

  @override
  String kanaLeft(int n) {
    return '$n बाकी';
  }

  @override
  String get kanaPenalty => '+5 से.';

  @override
  String get kanaNewRecord => 'नया रिकॉर्ड';

  @override
  String kanaMistakes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गलतियाँ',
      one: '1 गलती',
      zero: 'कोई गलती नहीं',
    );
    return '$_temp0';
  }

  @override
  String get kanaPlayAgain => 'फिर खेलें';

  @override
  String get kanaBackToDojo => 'डोजो पर लौटें';

  @override
  String get kanaLearn => 'सीखें';

  @override
  String get kanaLearnBlurb =>
      'एक बार में एक पंक्ति: देखें, सुनें, फिर अभ्यास करें।';

  @override
  String get kanaPracticeMix =>
      'इसमें पिछली पंक्तियों के कुछ ऐसे काना भी हैं जिन्हें अभी और अभ्यास चाहिए।';

  @override
  String get kanaLineKnown =>
      'आप यह पंक्ति जानते हैं। ताज़ा रखने के लिए कल फिर आएँ।';

  @override
  String get kanaLineNotYet =>
      'अभी पक्की नहीं हुई। बिना गलती एक और दौर और यह आपकी है।';

  @override
  String get kanaMore => 'और';

  @override
  String get kanaLess => 'कम';

  @override
  String kanaKnownOf(int known, int total) {
    return '$total में से $known याद';
  }

  @override
  String get kanaLearnHint =>
      'किसी पंक्ति पर टैप करके उसे खोलें। सब कुछ इसी पेज पर है।';

  @override
  String get kanaShowTable => 'काना तालिका दिखाएँ';

  @override
  String get kanaHideTable => 'तालिका छिपाएँ';

  @override
  String get kanaNext => 'अगला';

  @override
  String get kanaPrevious => 'पिछला';

  @override
  String get kanaPractise => 'अभ्यास करें';

  @override
  String get kanaNextRow => 'अगली पंक्ति';

  @override
  String get onDefinition =>
      'चीनी भाषा से आया उच्चारण। अधिकतर तब, जब कई कांजी मिलकर एक शब्द बनाते हैं। यहाँ काताकाना में लिखा है।';

  @override
  String get kunDefinition =>
      'मूल जापानी उच्चारण। अधिकतर तब, जब कांजी अकेला हो या उसके बाद हिरागाना आए। यहाँ हिरागाना में लिखा है।';

  @override
  String get notebook => 'नोटबुक';

  @override
  String get saveWord => 'नोटबुक में सहेजें';

  @override
  String get savedRemove => 'सहेजा गया — हटाएँ';

  @override
  String get removeWord => 'हटाएँ';

  @override
  String get notebookEmpty =>
      'अभी कोई शब्द नहीं। कहानी में किसी शब्द, या किसी शब्द के पास बने बुकमार्क पर टैप करके उसे यहाँ सहेजें।';

  @override
  String get newKanji => 'नए कांजी';

  @override
  String get tapWordsHint => 'अर्थ देखने के लिए किसी भी शब्द पर टैप करें।';

  @override
  String get undoRestore => 'पिछली पुनर्स्थापना रद्द करें';

  @override
  String get undoRestoreHint => 'पुनर्स्थापना से पहले की प्रगति वापस लाता है।';

  @override
  String get undoRestoreBody => 'पुनर्स्थापना के बाद जो पढ़ा है वह मिट जाएगा।';

  @override
  String get undoRestoreDone => 'आपकी पिछली प्रगति वापस आ गई है।';

  @override
  String takeQuiz(String name) {
    return 'क्विज़ दें: $name';
  }

  @override
  String get finishN5First => 'N5 पूरा करें या परीक्षा दें';

  @override
  String levelLockedNote(String level) {
    return '$level के नए कांजी खोलने के लिए N5 के सभी क्विज़ पास करें।';
  }

  @override
  String get newLimitReached => 'आज के नए कांजी आप शुरू कर चुके हैं।';

  @override
  String get kanaFont => 'काना फ़ॉन्ट';

  @override
  String get kanaFontHint => 'हिरागाना और काताकाना का आकार।';

  @override
  String get kanaFontDigital => 'डिजिटल';

  @override
  String get kanaFontBrush => 'ब्रश';

  @override
  String get creditKana => 'काना फ़ॉन्ट';

  @override
  String get creditKanaBody =>
      'हिरागाना और काताकाना के लिए, M+ FONTS परियोजना का।';

  @override
  String get alreadyKnow => 'यह मुझे आता है';

  @override
  String learnMore(int n) {
    return '$n और सीखें';
  }

  @override
  String get heavyDayNote =>
      'एक दिन के लिए ये बहुत नए कांजी हैं: दोहराव जमा हो जाएगा।';

  @override
  String examEntry(String level) {
    return 'मुझे $level आता है: परीक्षा दें';
  }

  @override
  String examTitle(String level) {
    return '$level स्तर परीक्षा';
  }

  @override
  String get examIntro =>
      '35 प्रश्न, लगभग 15 से 20 मिनट। पास होने के लिए कुल 80% और हर भाग में कम से कम आधे सही चाहिए। पिछले प्रश्न पर नहीं लौट सकते।';

  @override
  String get examStart => 'परीक्षा शुरू करें';

  @override
  String get examSecReading => 'पढ़ना';

  @override
  String get examSecWriting => 'लिखना';

  @override
  String get examSecContext => 'वाक्य में शब्द';

  @override
  String get examSecPassage => 'छोटे पाठ';

  @override
  String get examAskReading => 'रेखांकित शब्द कैसे पढ़ा जाता है?';

  @override
  String get examAskWriting => 'रेखांकित शब्द कैसे लिखा जाता है?';

  @override
  String get examAskContext => 'कौन-सा शब्द वाक्य पूरा करता है?';

  @override
  String get examAskPassage => 'पढ़ें और उत्तर दें।';

  @override
  String get examNext => 'अगला';

  @override
  String get examFinish => 'समाप्त';

  @override
  String get examPassed => 'आप पास हो गए!';

  @override
  String examPassedBody(String level) {
    return 'अगला स्तर खुल गया है। $level तक के कांजी ज्ञात माने जाएंगे और धीरे-धीरे दोहराव में लौटेंगे; जो गलत हुए वे सिखाए जाएंगे।';
  }

  @override
  String get examFailed => 'इस बार नहीं';

  @override
  String examRetry(String when) {
    return 'आप $when फिर कोशिश कर सकते हैं।';
  }

  @override
  String get examWeak => 'अभ्यास के लिए मॉड्यूल';

  @override
  String get examLeaveTitle => 'परीक्षा छोड़ें?';

  @override
  String get examLeaveBody => 'आपके उत्तर मिट जाएंगे।';

  @override
  String get examLeave => 'छोड़ें';

  @override
  String examCooldown(String when) {
    return 'स्तर परीक्षा $when फिर उपलब्ध होगी।';
  }

  @override
  String skipTitle(String level) {
    return 'सीधे $level पर जाएँ';
  }

  @override
  String skipBody(String level) {
    return '$level तक सब आता है? उसकी परीक्षा दें। पास होने पर वे कांजी ज्ञात माने जाएंगे और अगला स्तर आपका होगा।';
  }

  @override
  String skipExam(String level) {
    return '$level की परीक्षा दें';
  }

  @override
  String get examWeakKanji => 'अभ्यास के लिए कांजी';

  @override
  String get certificate => 'प्रमाणपत्र';

  @override
  String get certName => 'आपका नाम (वैकल्पिक)';

  @override
  String get certThisIs => 'यह प्रमाणपत्र है';

  @override
  String get certFor => 'स्तर की परीक्षा पास करने पर';

  @override
  String certScore(int score, int total) {
    return '$total में से $score सही';
  }

  @override
  String get certDisclaimer =>
      'Kippu ऐप का प्रमाणपत्र। यह आधिकारिक JLPT नहीं है।';

  @override
  String certShareText(String level) {
    return 'मैंने Kippu पर $level की परीक्षा पास की!';
  }

  @override
  String get share => 'साझा करें';

  @override
  String get shareAchievement => 'उपलब्धि साझा करें';

  @override
  String get shareFailed => 'यह डिवाइस चित्र साझा नहीं कर सका।';

  @override
  String get sectionAchievements => 'उपलब्धियाँ';

  @override
  String certOfLevel(String level) {
    return '$level प्रमाणपत्र';
  }

  @override
  String get widgetTitle => 'आज के कांजी का विजेट';

  @override
  String get widgetHint => 'आज का कांजी होम स्क्रीन पर रखता है।';

  @override
  String get add => 'जोड़ें';

  @override
  String get widgetManual =>
      'होम स्क्रीन पर खाली जगह दबाकर रखें और विजेट चुनें।';

  @override
  String get celebrations => 'जश्न';

  @override
  String get celebrationsHint => 'कोई पड़ाव पूरा होने पर एनिमेशन।';

  @override
  String get celebrateContinue => 'आगे बढ़ें';

  @override
  String get celReviewTitle => 'आज का टिकट पूरा!';

  @override
  String celReviewDetail(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इस सत्र में $count जवाब।',
      one: 'इस सत्र में 1 जवाब।',
    );
    return '$_temp0';
  }

  @override
  String get celQuizTitle => 'मॉड्यूल पास!';

  @override
  String celQuizDetail(String module) {
    return 'आपने “$module” की पूरी कहानी पढ़ी।';
  }

  @override
  String celExamTitle(String level) {
    return 'आपने $level पास कर लिया!';
  }

  @override
  String get celExamDetail =>
      'अगला पड़ाव: ऊँचा स्तर। आपका प्रमाणपत्र तैयार है।';

  @override
  String get celKanaTitle => 'चुनौती पूरी!';

  @override
  String celKanaDetail(String time) {
    return 'आपका समय: $time।';
  }

  @override
  String get celRecordTitle => 'नया रिकॉर्ड!';

  @override
  String celRecordDetail(String time) {
    return 'आपका सबसे अच्छा समय: $time।';
  }

  @override
  String celStreakTitle(int count) {
    return 'लगातार $count दिन!';
  }

  @override
  String get celStreakDetail => 'धीरे और लगातार ही पहुँचाता है।';

  @override
  String get practiceReview => 'ये कांजी दोहराएँ';

  @override
  String get practiceTitle => 'दोहराव';

  @override
  String get practiceNote => 'सिर्फ़ दोहराव: कार्यक्रम नहीं बदलता।';

  @override
  String practiceGroup(int number) {
    return 'समूह $number';
  }

  @override
  String get practiceDone => 'अभ्यास पूरा';

  @override
  String practiceSummary(int total, int missed) {
    return '$total कांजी का अभ्यास, $missed पर ध्यान दें।';
  }

  @override
  String practiceMissed(int count) {
    return 'केवल ग़लत वाले ($count)';
  }

  @override
  String get practiceAgain => 'फिर अभ्यास करें';

  @override
  String get practiceBack => 'वापस';

  @override
  String get levelHint => 'जो अभी नहीं पढ़ना, उसे हटा दें। प्रगति बनी रहती है।';

  @override
  String levelDue(int reviews, int fresh) {
    return '$reviews दोहराव · $fresh नए';
  }

  @override
  String levelReview(int count) {
    return 'कुछ बाकी नहीं: चुने $count दोहराएँ';
  }

  @override
  String get quizKnow => 'यह मॉड्यूल आता है: क्विज़ दें';

  @override
  String get breakTitle => 'दोहराव पूरा';

  @override
  String breakNext(int count) {
    return 'अब आज के नए कांजी: $count';
  }

  @override
  String get breakRight => 'सही';

  @override
  String get breakWrong => 'गलत';

  @override
  String get breakGo => 'चलिए';

  @override
  String get reviewsLabel => 'दोहराव';

  @override
  String rightWrong(int right, int wrong) {
    return '$right सही · $wrong गलत';
  }

  @override
  String get tutSkip => 'छोड़ें';

  @override
  String get tutNext => 'आगे';

  @override
  String get tutStart => 'शुरू करें';

  @override
  String get tutWelcomeTitle => 'आपका आना अच्छा लगा';

  @override
  String get tutWelcomeBody =>
      'जापानी सीखना एक सफ़र है और Kippu आपका टिकट: きっぷ (kippu) का मतलब यही है। न कोई जल्दी, न पहले से कुछ जानना ज़रूरी।';

  @override
  String get tutCardTitle => 'कार्ड कैसे इस्तेमाल करें';

  @override
  String get tutCardFlip =>
      'कांजी देखें, याद करने की कोशिश करें, फिर जवाब देखने के लिए टैप करें।';

  @override
  String get tutCardThrow => 'याद था तो दाईं ओर खींचें, नहीं था तो बाईं ओर।';

  @override
  String get tutCardMore =>
      'कार्ड छोड़ने के लिए ऊपर और पिछला जवाब वापस लेने के लिए नीचे स्वाइप करें।';

  @override
  String get tutRepeatTitle => 'कांजी वापस क्यों आता है';

  @override
  String get tutRepeatBody =>
      'नया कांजी उसी दिन लौटता है, फिर 1, 3 और 7 दिन बाद। उसके बाद अंतर बढ़ता जाता है: हफ़्ते, फिर महीने।';

  @override
  String get tutRepeatMiss =>
      'भूल गए? कोई बात नहीं: वह कुछ मिनट में लौटकर फिर से शुरू होता है।';

  @override
  String get tutUseTitle => 'बेहतर इस्तेमाल का तरीका';

  @override
  String get tutUseDaily =>
      'दिन में एक बार पूरा सत्र करें: पहले दोहराव, फिर नए कांजी। दोहराव से दिन भर जाए तो नए कम आते हैं।';

  @override
  String get tutUseHonest =>
      'ईमानदार रहें। अटक गए और जवाब नहीं आया, तो बाईं ओर खींचें: तभी दोहराव सही चलता है।';

  @override
  String get tutUseForgiven => 'एक दिन छूट गया? एक दिन माफ़ है।';

  @override
  String get tutToday => 'आज';

  @override
  String get tutNew => 'रोज़ नए';

  @override
  String get tutReviews => 'अधिकतम दोहराव';

  @override
  String get tutMoreTitle => 'और भी';

  @override
  String get tutMoreModules =>
      'मॉड्यूल देखने, क्या पढ़ना है चुनने और क्विज़ देने के लिए N5 खोलें। पहले से आता है? परीक्षा देकर आगे बढ़ें।';

  @override
  String get tutMoreKana =>
      'काना डोजो हिरागाना और काताकाना सिखाता है। अभी पढ़ना नहीं आता तो वहीं से शुरू करें।';

  @override
  String get tutMoreSettings =>
      'सेटिंग में रोज़ के कांजी, रूप और आवाज़ बदल सकते हैं।';

  @override
  String get tutReplay => 'ट्यूटोरियल';

  @override
  String get tutReplayHint => 'ऐप कैसे काम करता है, एक बार फिर।';

  @override
  String get kanaHelpTitle => 'हिरागाना और काताकाना में क्या फ़र्क है?';

  @override
  String get kanaHelpSame =>
      'ये एक ही ध्वनियों को लिखने के दो तरीके हैं: あ और ア दोनों \"a\" हैं। कांजी के उलट, इनका अपना कोई अर्थ नहीं।';

  @override
  String get kanaHelpHira =>
      'गोल आकार। जापानी शब्दों और वाक्य को जोड़ने वाले व्याकरण के लिए।';

  @override
  String get kanaHelpKata =>
      'सीधे-कोणीय आकार। दूसरी भाषाओं के शब्द, विदेशी नाम, आवाज़ें और ज़ोर देने के लिए।';

  @override
  String get kanaHelpStart => 'हिरागाना से शुरू करें: वह हर जगह दिखता है।';

  @override
  String get guideTitle => 'जापानी गाइड';

  @override
  String get guideStart => 'शुरुआत';

  @override
  String get guideWriting => 'लिखावट';

  @override
  String get guideGrammar => 'मूल व्याकरण';

  @override
  String get guideAdvanced => 'आगे बढ़ें';

  @override
  String get askKanaTitle => 'क्या आप हिरागाना और काताकाना पढ़ लेते हैं?';

  @override
  String get askKanaBody =>
      'ये जापानी की दो \"वर्णमालाएँ\" हैं। बाकी सब इन्हीं पर टिका है।';

  @override
  String get askKanaNo => 'अभी नहीं';

  @override
  String get askKanaNoHint => 'रोमाजी की मदद से हिरागाना से शुरू करें।';

  @override
  String get askKanaYes => 'हाँ, पढ़ लेता हूँ';

  @override
  String get askKanaYesHint => 'सीधे कांजी पर जाएँ।';

  @override
  String get pathStamp => 'पहला कदम';

  @override
  String get pathTitle => 'हिरागाना से शुरू करें';

  @override
  String pathProgress(int done, int total) {
    return '$total में से $done सीखे';
  }

  @override
  String get pathContinue => 'हिरागाना के पाठ';

  @override
  String get pathSkip => 'छोड़कर कांजी पर जाएँ';

  @override
  String get pathAsk => 'हिरागाना से पहले कांजी?';

  @override
  String get pathAskBody =>
      'पढ़ने के तरीके काना में लिखे होते हैं, इसलिए पहले हिरागाना पूरा करने से कांजी बहुत आसान हो जाते हैं। अभी जाना चाहें तो रोमाजी मदद करेगा।';

  @override
  String get romajiSetting => 'रोमाजी';

  @override
  String get romajiSettingHint =>
      'पढ़ने के नीचे रोमन अक्षर। काना अच्छे से पढ़ने लगें तो बंद कर दें।';

  @override
  String get tutMoreGuide => '(!) बटन जब चाहें जापानी को शुरू से समझाता है।';

  @override
  String get guideHistory => 'इतिहास';

  @override
  String get guideSounds => 'उच्चारण';

  @override
  String get guideForeign => 'विदेशी शब्द';

  @override
  String get guideCuriosities => 'रोचक बातें';

  @override
  String guideNext(String section) {
    return 'आगे: $section';
  }

  @override
  String get introChapterWelcome => 'स्वागत';

  @override
  String get introChapterYou => 'आपके बारे में';

  @override
  String get introChapterHow => 'यह कैसे चलता है';

  @override
  String get introChapterGo => 'सब तैयार';

  @override
  String get introRouteTitle => 'आपका सफ़र';

  @override
  String get introRouteBody =>
      'तीन पड़ाव, एक-एक करके। रोज़ कुछ मिनट काफ़ी हैं।';

  @override
  String get introStopSounds => 'ध्वनियाँ';

  @override
  String get introStopSoundsHint =>
      'हिरागाना और काताकाना, ध्वनियों की दो लिपियाँ।';

  @override
  String get introStopKanji => 'कांजी';

  @override
  String get introStopKanjiHint =>
      'N5 से आगे, रोज़ कुछ नए, सही समय पर दोहराए गए।';

  @override
  String get introStopLanguage => 'भाषा';

  @override
  String get introStopLanguageHint =>
      'उच्चारण, इतिहास, व्याकरण और रोचक बातें, (!) बटन में।';

  @override
  String get introBonVoyage => 'यात्रा शुभ हो';

  @override
  String get kanaLessonIntro =>
      'जापानी में 46 मूल ध्वनियाँ हैं और हर काना उनमें से एक है। हर पाठ तालिका की एक पंक्ति है: काना देखें, उसे सुनें, फिर अभ्यास करें। दिन में एक-दो पंक्तियाँ काफ़ी हैं। हर ध्वनि ज़ोर से बोलें और अगले दिन पहले एक छोटा दोहराव करें।';

  @override
  String get kanaTipShi => '\"शि\" पढ़ें, जैसे \"शिक्षक\" का पहला अक्षर।';

  @override
  String get kanaTipChi => '\"चि\" पढ़ें, जैसे \"चिड़िया\" का पहला अक्षर।';

  @override
  String get kanaTipTsu => '\"त्सु\" पढ़ें: \"त्स\" के बाद छोटा \"उ\"।';

  @override
  String get kanaTipFu =>
      '\"फ़ु\" पढ़ें, पर हल्का: होंठों के बीच से फूँकें, दाँत न छुएँ।';

  @override
  String get kanaTipHa =>
      '\"हा\" पढ़ें। विषय बताने वाले कण के रूप में इसे \"वा\" पढ़ते हैं: watashi wa।';

  @override
  String get kanaTipHe =>
      '\"हे\" पढ़ें। दिशा बताने वाले कण के रूप में इसे \"ए\" पढ़ते हैं।';

  @override
  String get kanaTipWo =>
      '\"ओ\" पढ़ें, お के समान। यह लगभग सिर्फ़ कर्म बताने वाले कण के रूप में आता है: hon o yomu।';

  @override
  String get kanaTipN =>
      'यह एकमात्र काना है जो न स्वर है, न व्यंजन + स्वर। यह नासिक्य ध्वनि है, \"न\" या \"म\" जैसी, और पूरी एक मात्रा लेती है।';

  @override
  String get kanaTipJi =>
      'じ और ぢ दोनों \"जि\" पढ़े जाते हैं। आपको लगभग हमेशा じ ही मिलेगा।';

  @override
  String get kanaTipZu =>
      'ず और づ दोनों \"ज़ु\" पढ़े जाते हैं। आपको लगभग हमेशा ず ही मिलेगा।';

  @override
  String get kanaMarkDakuten =>
      'दो छोटी रेखाएँ ゛ (तेन-तेन) ध्वनि में गले का कंपन ला देती हैं।';

  @override
  String get kanaMarkHandakuten =>
      'छोटा गोला ゜ (मारु) h ध्वनि को p बना देता है।';

  @override
  String kanaSameAs(String kana) {
    return '$kana के समान ध्वनि';
  }

  @override
  String get guideStudy => 'कैसे पढ़ें';

  @override
  String kanaOrigin(String kanji) {
    return 'कांजी $kanji से बना';
  }

  @override
  String get kanaStrokes => 'लिखने का क्रम';

  @override
  String get kanaReadTitle => 'पढ़ें';

  @override
  String get kanaReadBlurb =>
      'सिर्फ़ काना में लिखे छोटे पाठ। पहले पढ़ें, फिर जाँचें।';

  @override
  String get kanaReadSound => 'उच्चारण';

  @override
  String get kanaReadMeaning => 'अर्थ';

  @override
  String get kanaExamTitle => 'काना परीक्षा';

  @override
  String get kanaExamBlurb =>
      'हिरागाना और काताकाना के 24 प्रश्न। पास होने के लिए 20 सही करें।';

  @override
  String get kanaExamAskSound => 'यह कौन-सी ध्वनि है?';

  @override
  String kanaExamAskKana(String sound) {
    return '“$sound” कौन-सा काना है?';
  }

  @override
  String get kanaExamAskWord => 'इस शब्द को कैसे पढ़ते हैं?';

  @override
  String kanaExamProgress(int n, int total) {
    return 'प्रश्न $n / $total';
  }

  @override
  String kanaExamPassedText(int score, int total) {
    return 'पास: $total में से $score। आप काना पढ़ सकते हैं!';
  }

  @override
  String kanaExamFailedText(int score, int total, int need) {
    return '$total में से $score। पास होने के लिए $need चाहिए: पाठ दोहराकर फिर कोशिश करें।';
  }

  @override
  String get kanaExamRetry => 'फिर से कोशिश करें';

  @override
  String get kanaExamDone => 'पूरा';

  @override
  String get kanaExamPassedBadge => 'पास';
}
