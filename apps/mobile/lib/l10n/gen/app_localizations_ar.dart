// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get levelBeginner => 'مبتدئ';

  @override
  String get levelElementary => 'أساسي';

  @override
  String get levelIntermediate => 'متوسط';

  @override
  String get levelPreAdvanced => 'قبل المتقدم';

  @override
  String get levelAdvanced => 'متقدم';

  @override
  String get shelves => 'الرفوف';

  @override
  String get settings => 'الإعدادات';

  @override
  String get credits => 'الشكر والتقدير';

  @override
  String get slowAndSteady => 'ببطء وثبات.';

  @override
  String get tagline => 'تعلّم. اليابانية.';

  @override
  String get today => 'اليوم';

  @override
  String get reviewsDueNewKanji => 'مراجعات مستحقة  +  كانجي جديد';

  @override
  String get startSession => 'ابدأ الجلسة';

  @override
  String get allDoneToday => 'انتهيت لهذا اليوم';

  @override
  String allDoneNext(String when) {
    return 'اكتمل  ·  التالي $when';
  }

  @override
  String get seen => 'المُشاهد';

  @override
  String get known => 'المعروف';

  @override
  String get reviews => 'المراجعات';

  @override
  String get weekMon => 'اثنين';

  @override
  String get weekTue => 'ثلاثاء';

  @override
  String get weekWed => 'أربعاء';

  @override
  String get weekThu => 'خميس';

  @override
  String get weekFri => 'جمعة';

  @override
  String get weekSat => 'سبت';

  @override
  String get weekSun => 'أحد';

  @override
  String daysInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أيام متتالية',
      one: 'يوم متتالٍ',
    );
    return '$_temp0';
  }

  @override
  String get missedDayForgiven => 'يُسمح بتفويت يوم واحد.';

  @override
  String get kanjiOfTheDay => 'كانجي اليوم';

  @override
  String strokeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ضربات',
      one: 'ضربة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'قريبًا';

  @override
  String jlptLevel(String level) {
    return 'JLPT $level';
  }

  @override
  String get undoLastAnswer => 'تراجع عن آخر إجابة';

  @override
  String get gestureHint => 'أعلى: تخطٍّ · أسفل: تراجع';

  @override
  String get swipeToAnswer => 'اسحب البطاقة';

  @override
  String get phaseNew => 'جديدة';

  @override
  String get phaseLearning => 'قيد التعلّم';

  @override
  String get phaseReview => 'مراجعة';

  @override
  String get phaseRelearning => 'إعادة تعلّم';

  @override
  String get nothingDue => 'لا شيء مستحق';

  @override
  String get sessionComplete => 'اكتملت الجلسة';

  @override
  String get answersLabel => 'الإجابات';

  @override
  String answeredSummary(int n, int newCount) {
    String _temp0 = intl.Intl.pluralLogic(
      newCount,
      locale: localeName,
      other: ' · $newCount جديدة',
      zero: '',
    );
    return '$n$_temp0';
  }

  @override
  String get nextLabel => 'التالي';

  @override
  String get nothingScheduled => 'لا شيء مجدول';

  @override
  String get backToShelves => 'العودة إلى الرفوف';

  @override
  String remainingLeft(int n) {
    return 'المتبقي $n';
  }

  @override
  String lockedPassQuiz(String name) {
    return 'اجتز اختبار «$name» لفتح المزيد من الكانجي.';
  }

  @override
  String get tapToReveal => 'المس للكشف';

  @override
  String get detailsAndStrokeOrder => 'التفاصيل وترتيب الضربات';

  @override
  String get labelOn => 'أون';

  @override
  String get labelKun => 'كون';

  @override
  String get strokesLabel => 'الضربات';

  @override
  String get wordLabel => 'كلمة';

  @override
  String get ratingAgain => 'مجددًا';

  @override
  String get ratingGood => 'جيد';

  @override
  String get listen => 'استمع';

  @override
  String get flipCard => 'اقلب البطاقة';

  @override
  String get skipCard => 'تخطَّ البطاقة';

  @override
  String get undoAnswer => 'تراجع';

  @override
  String cardFrontLabel(String kanji) {
    return 'بطاقة $kanji. انقر مرتين لإظهار الإجابة.';
  }

  @override
  String durMinutes(String n) {
    return '$n د';
  }

  @override
  String durHours(String n) {
    return '$n س';
  }

  @override
  String durDays(String n) {
    return '$n ي';
  }

  @override
  String durMonths(String n) {
    return '$n ش';
  }

  @override
  String durYears(String n) {
    return '$n سنة';
  }

  @override
  String get whenNow => 'الآن';

  @override
  String whenInMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بعد $n دقائق',
      one: 'بعد دقيقة',
    );
    return '$_temp0';
  }

  @override
  String whenTodayAt(String time) {
    return 'اليوم الساعة $time';
  }

  @override
  String get whenTomorrow => 'غدًا';

  @override
  String whenInDays(int n) {
    return 'بعد $n أيام';
  }

  @override
  String get sectionMeanings => 'المعاني';

  @override
  String get sectionReadings => 'القراءات';

  @override
  String get sectionCommonWords => 'كلمات شائعة';

  @override
  String get sectionExamples => 'أمثلة';

  @override
  String get tapKanjiHint => 'المس أي كانجي لرؤية قراءته ومعناه.';

  @override
  String get sectionStrokeOrder => 'ترتيب الضربات';

  @override
  String get infoRadical => 'الجذر';

  @override
  String get infoCode => 'الرمز';

  @override
  String get onyomi => 'أون يومي';

  @override
  String get kunyomi => 'كون يومي';

  @override
  String get noWords => 'لا توجد كلمات';

  @override
  String get noExamples => 'لا توجد أمثلة';

  @override
  String get noStrokeData => 'لا توجد بيانات ضربات لهذا الكانجي';

  @override
  String tatoebaNumber(String id) {
    return 'Tatoeba #$id';
  }

  @override
  String get replay => 'إعادة';

  @override
  String get romaji => 'الروماجي';

  @override
  String get meaningLabel => 'المعنى';

  @override
  String get usualReadings => 'القراءات المعتادة';

  @override
  String readAsPartOf(String word) {
    return 'يُقرأ كجزء من $word';
  }

  @override
  String get noDataForKanji => 'لا توجد بيانات لهذا الكانجي.';

  @override
  String get modulesTitle => 'الوحدات';

  @override
  String get modulesBlurb =>
      'تعلّم كانجي وحدة ما، ثم اجتز اختبارها لفتح التالية.';

  @override
  String get testModeBanner => 'وضع الاختبار · افتح كل الاختبارات الآن';

  @override
  String get resetQuizResults => 'إعادة ضبط نتائج الاختبارات';

  @override
  String studyLevelKanji(String level) {
    return 'ادرس كانجي $level';
  }

  @override
  String kanjiLearned(int seen, int total) {
    return 'تم تعلّم $seen / $total كانجي';
  }

  @override
  String lockedPassFirst(String name) {
    return 'مغلق · اجتز «$name» أولًا';
  }

  @override
  String learnMoreToUnlock(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تعلّم $n كانجي أخرى لفتح الاختبار',
      one: 'تعلّم كانجي واحدًا آخر لفتح الاختبار',
    );
    return '$_temp0';
  }

  @override
  String quizPassed(int best) {
    return 'نجحت $best/6 · جرّب قصة أخرى';
  }

  @override
  String quizBest(int best, int need) {
    return 'الأفضل $best/6 · المطلوب $need · حاول مجددًا';
  }

  @override
  String quizTake(int need) {
    return 'ابدأ الاختبار · المطلوب $need/6';
  }

  @override
  String quizTitle(String name) {
    return 'اختبار · $name';
  }

  @override
  String get seeResult => 'عرض النتيجة';

  @override
  String get questionRead => 'كيف تُقرأ هذه؟';

  @override
  String get questionWord => 'ما هذه الكلمة؟';

  @override
  String get questionMeaning => 'ماذا تعني هذه؟';

  @override
  String get modulePassed => 'اجتزت الوحدة';

  @override
  String get notYet => 'ليس بعد';

  @override
  String get lastModuleOfLevel => 'كانت تلك آخر وحدة في هذا المستوى.';

  @override
  String get nextModuleOpen => 'الوحدة التالية مفتوحة.';

  @override
  String needToPass(int n) {
    return 'تحتاج إلى $n للنجاح. اقرأ القصة أدناه ثم أعد المحاولة بقصة جديدة.';
  }

  @override
  String get theStory => 'القصة';

  @override
  String get theWords => 'الكلمات';

  @override
  String get backToModules => 'العودة إلى الوحدات';

  @override
  String get tryNewStory => 'جرّب قصة جديدة';

  @override
  String get creditsIntro =>
      'يقوم Kippu على بيانات مفتوحة صنعها آخرون. شكرًا لهم جميعًا.';

  @override
  String get creditsLicenceNote =>
      'يبقى المحتوى المشتق من مصادر CC BY-SA بالترخيص نفسه. شيفرة التطبيق بترخيص MIT.';

  @override
  String get creditKanjiWords => 'الكانجي والكلمات';

  @override
  String get creditKanjiWordsBody =>
      'Electronic Dictionary Research and Development Group، عبر kanjiapi.dev.';

  @override
  String get creditStrokeOrder => 'ترتيب الضربات';

  @override
  String get creditStrokeBody => 'أولريش آبل والمساهمون.';

  @override
  String get creditSentences => 'جمل الأمثلة';

  @override
  String get creditSentencesBody =>
      'الجمل وترجماتها كتبها مساهمو Tatoeba. تعرض كل جملة رقمها في Tatoeba.';

  @override
  String get creditTypeface => 'الخط';

  @override
  String get creditTypefaceBody => 'Fontworks Inc. والمساهمون.';

  @override
  String get creditMono => 'الخط أحادي المسافة';

  @override
  String get creditMonoBody => 'IBM Corp. والمساهمون.';

  @override
  String get creditSrs => 'التكرار المتباعد';

  @override
  String get creditSrsBody =>
      'خوارزمية الجدولة من تأليف جاريت يي ومشروع open-spaced-repetition، أُعيد تنفيذها هنا اعتمادًا على وصفها المنشور.';

  @override
  String get voiceTitle => 'الصوت';

  @override
  String get voiceHint => 'المس واحدًا للاستماع إليه واختياره.';

  @override
  String get noJapaneseVoices => 'لم يُعثر على أصوات يابانية في هذا الجهاز.';

  @override
  String get onlineVoice => 'صوت عبر الإنترنت';

  @override
  String get voiceAutomatic => 'تلقائي';

  @override
  String get loadErrorTitle => 'تعذّر تحميل الكانجي';

  @override
  String get loadErrorBody =>
      'حدث خطأ أثناء قراءة بيانات الدراسة. حاول مجددًا؛ وإن تكرر ذلك فأغلق التطبيق وافتحه من جديد.';

  @override
  String get tryAgain => 'حاول مجددًا';

  @override
  String get sectionLook => 'المظهر';

  @override
  String get sectionStudy => 'الدراسة';

  @override
  String get sectionCard => 'البطاقة';

  @override
  String get sectionData => 'بياناتك';

  @override
  String get sectionAbout => 'حول';

  @override
  String get language => 'اللغة';

  @override
  String get languageHint =>
      'الأزرار والقوائم ومعاني الكانجي ووحدات N5. تبقى جمل الأمثلة ومعظم الكلمات فوق N5 بالإنجليزية.';

  @override
  String get languageSystem => 'النظام';

  @override
  String get theme => 'السمة';

  @override
  String get themePaper => 'ورقي';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeHintPaper => 'حبر أسود على ورق أبيض.';

  @override
  String get themeHintDark => 'حبر فاتح على ورقة داكنة، مريح للعينين ليلًا.';

  @override
  String get themeHintSystem => 'يتبع جهازك: ورقي نهارًا وداكن ليلًا.';

  @override
  String get textSize => 'حجم النص';

  @override
  String get textSizeHint => 'يكبّر أو يصغّر كل النصوص في التطبيق.';

  @override
  String get sizeSmall => 'صغير';

  @override
  String get sizeNormal => 'عادي';

  @override
  String get sizeLarge => 'كبير';

  @override
  String get sizeHuge => 'ضخم';

  @override
  String get newPerDay => 'كانجي جديد يوميًا';

  @override
  String get newPerDayHint => 'عدد الكانجي التي تبدأها كل يوم.';

  @override
  String get reviewsPerDay => 'المراجعات في اليوم';

  @override
  String get reviewsPerDayHint =>
      'ما يتبقى ينتظر إلى الغد. حين يمتلئ اليوم تقل الكانجي الجديدة.';

  @override
  String get limitAll => 'الكل';

  @override
  String get cardOrder => 'ترتيب البطاقات';

  @override
  String get cardOrderHint => 'بماذا تبدأ الجلسة.';

  @override
  String get orderDueFirst => 'المراجعات أولًا';

  @override
  String get orderNewFirst => 'الجديد أولًا';

  @override
  String get orderMixed => 'مختلط';

  @override
  String get targetMemory => 'هدف التذكّر';

  @override
  String get targetMemoryHigh =>
      'ستتذكر تقريبًا كل شيء، مع مراجعات أكثر بكثير.';

  @override
  String get targetMemoryMid => 'متوازن: الإعداد الموصى به.';

  @override
  String get targetMemoryLow => 'مراجعات أقل؛ وستنسى أكثر قليلًا.';

  @override
  String get missedReturns => 'تعود البطاقة الخاطئة بعد';

  @override
  String get missedReturnsHint => 'عدد الدقائق قبل أن تعود بطاقة أخطأت فيها.';

  @override
  String get autoPlay => 'القراءة بصوت عالٍ عند الكشف';

  @override
  String get autoPlayHint => 'يشغّل القراءة عند قلب البطاقة.';

  @override
  String get showIntervals => 'إظهار موعد المراجعة التالية';

  @override
  String get showIntervalsHint => 'المدد 10 د / 1 ي / 4 ي أسفل كل إجابة.';

  @override
  String get gestureHints => 'تلميحات الإيماءات';

  @override
  String get gestureHintsHint => 'تذكير التخطي / التراجع / القلب أسفل البطاقة.';

  @override
  String get vibration => 'الاهتزاز';

  @override
  String get vibrationHint => 'اهتزاز خفيف عند اللمس والسحب.';

  @override
  String get reduceMotion => 'تقليل الحركة';

  @override
  String get reduceMotionHint => 'يقلب البطاقة فورًا.';

  @override
  String get choose => 'اختر';

  @override
  String get copy => 'انسخ';

  @override
  String get paste => 'الصق';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get erase => 'امسح';

  @override
  String get cancel => 'إلغاء';

  @override
  String get restore => 'استعادة';

  @override
  String get copyBackup => 'نسخ نسخة احتياطية';

  @override
  String get copyBackupHint => 'يضع كل تقدمك في الحافظة كنص.';

  @override
  String get restoreBackup => 'استعادة نسخة احتياطية';

  @override
  String get restoreBackupHint => 'يستبدل تقدمك بنسخة احتياطية منسوخة.';

  @override
  String get resetSettings => 'إعادة ضبط الإعدادات';

  @override
  String get resetSettingsHint => 'العودة إلى الافتراضي. يبقى تقدمك محفوظًا.';

  @override
  String get eraseProgress => 'مسح كل التقدم';

  @override
  String get eraseProgressHint =>
      'يحذف كل البطاقات والتتابع ونتائج الاختبارات.';

  @override
  String get backupCopied => 'تم نسخ النسخة الاحتياطية. الصقها في مكان آمن.';

  @override
  String get noBackupOnClipboard =>
      'لا توجد نسخة احتياطية من Kippu في الحافظة.';

  @override
  String get restoreTitle => 'استعادة هذه النسخة؟';

  @override
  String get restoreBody => 'سيتم استبدال تقدمك الحالي.';

  @override
  String restoredCards(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تمت استعادة $n بطاقات.',
      one: 'تمت استعادة بطاقة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get resetSettingsTitle => 'إعادة ضبط الإعدادات؟';

  @override
  String get resetSettingsBody => 'ستعود كل الخيارات إلى قيمها الافتراضية.';

  @override
  String get settingsWereReset => 'تمت إعادة ضبط الإعدادات.';

  @override
  String get eraseTitle => 'مسح كل التقدم؟';

  @override
  String get eraseBody =>
      'لا يمكن التراجع عن هذا. انسخ نسخة احتياطية أولًا إن كنت قد تحتاجها.';

  @override
  String get progressErased => 'تم مسح التقدم.';

  @override
  String get designAssets => 'موارد التصميم';

  @override
  String get designAssetsHint =>
      'الشعار والألوان وأجزاء البطاقة للأعمال الفنية.';

  @override
  String get open => 'افتح';

  @override
  String get kanaDojo => 'دوجو الكانا';

  @override
  String get kanaOptional => 'اختياري';

  @override
  String kanaMastered(int seen, int total) {
    return 'أتقنت $seen/$total';
  }

  @override
  String get hiragana => 'هيراغانا';

  @override
  String get katakana => 'كاتاكانا';

  @override
  String get kanaDakuten => 'تضمين الداكوتن (が ぱ)';

  @override
  String get timeAttack => 'تحدي الوقت';

  @override
  String get timeAttackBlurb =>
      'كل الكانا بأسرع ما يمكن. كل خطأ يكلفك 5 ثوانٍ.';

  @override
  String get kanaChartHint => 'المس حرف كانا لسماعه. ▶ للتدرب على صف.';

  @override
  String get kanaPracticeRow => 'تدرّب على الصف';

  @override
  String get kanaStudyHint => 'المس الدائرة لسماعه.';

  @override
  String get kanaStart => 'ابدأ';

  @override
  String get kanaTap => 'اختيار';

  @override
  String get kanaType => 'كتابة';

  @override
  String get kanaTypeHint => 'اكتب القراءة';

  @override
  String get kanaPickOne => 'اختر واحدًا على الأقل.';

  @override
  String get kanaNoBest => 'لا يوجد رقم قياسي بعد.';

  @override
  String kanaBest(String time) {
    return 'أفضل وقت: $time';
  }

  @override
  String kanaLeft(int n) {
    return 'المتبقي $n';
  }

  @override
  String get kanaPenalty => '+5 ث';

  @override
  String get kanaNewRecord => 'رقم قياسي جديد';

  @override
  String kanaMistakes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n خطأ',
      few: '$n أخطاء',
      two: 'خطآن',
      one: 'خطأ واحد',
      zero: 'بلا أخطاء',
    );
    return '$_temp0';
  }

  @override
  String get kanaPlayAgain => 'العب مجددًا';

  @override
  String get kanaBackToDojo => 'العودة إلى الدوجو';

  @override
  String get kanaLearn => 'تعلّم';

  @override
  String get kanaLearnBlurb => 'صفًا بصف: انظر واستمع ثم تدرّب.';

  @override
  String get kanaPracticeMix =>
      'تتضمن بعض رموز الكانا من أسطر سابقة ما زالت تحتاج إلى تثبيت.';

  @override
  String get kanaLineKnown => 'أنت تعرف هذا السطر. عُد إليه غدًا ليبقى حاضرًا.';

  @override
  String get kanaLineNotYet => 'لم يثبت بعد. جولة أخرى بلا أخطاء ويصبح لك.';

  @override
  String get kanaMore => 'المزيد';

  @override
  String get kanaLess => 'أقل';

  @override
  String kanaKnownOf(int known, int total) {
    return '$known من $total معروف';
  }

  @override
  String get kanaLearnHint => 'المس سطرًا لفتحه. كل شيء في هذه الصفحة.';

  @override
  String get kanaShowTable => 'إظهار جدول الكانا';

  @override
  String get kanaHideTable => 'إخفاء الجدول';

  @override
  String get kanaNext => 'التالي';

  @override
  String get kanaPrevious => 'السابق';

  @override
  String get kanaPractise => 'تدرّب';

  @override
  String get kanaNextRow => 'الصف التالي';

  @override
  String get onDefinition =>
      'القراءة القادمة من الصينية. تُستخدم غالبًا عند اتحاد عدة أحرف كانجي في كلمة. تُكتب هنا بالكاتاكانا.';

  @override
  String get kunDefinition =>
      'القراءة اليابانية الأصلية. تُستخدم غالبًا عندما يأتي الكانجي وحده أو تتبعه هيراغانا. تُكتب هنا بالهيراغانا.';

  @override
  String get notebook => 'الدفتر';

  @override
  String get saveWord => 'احفظ في الدفتر';

  @override
  String get savedRemove => 'محفوظة — إزالة';

  @override
  String get removeWord => 'إزالة';

  @override
  String get notebookEmpty =>
      'لا توجد كلمات بعد. اضغط على كلمة في قصة، أو على علامة الحفظ بجانب كلمة، لتبقى هنا.';

  @override
  String get newKanji => 'كانجي جديد';

  @override
  String get tapWordsHint => 'اضغط على أي كلمة لمعرفة معناها.';

  @override
  String get undoRestore => 'التراجع عن آخر استعادة';

  @override
  String get undoRestoreHint => 'يعيد التقدم الذي كان لديك قبل الاستعادة.';

  @override
  String get undoRestoreBody => 'سيضيع ما درسته بعد الاستعادة.';

  @override
  String get undoRestoreDone => 'عاد تقدمك السابق.';

  @override
  String takeQuiz(String name) {
    return 'خض الاختبار: $name';
  }

  @override
  String get finishN5First => 'أكمل N5 أو خض الاختبار';

  @override
  String levelLockedNote(String level) {
    return 'اجتز كل اختبارات N5 لفتح كانجي $level الجديدة.';
  }

  @override
  String get newLimitReached => 'لقد بدأت كانجي اليوم الجديدة بالفعل.';

  @override
  String get kanaFont => 'خط الكانا';

  @override
  String get kanaFontHint => 'شكل حروف الهيراغانا والكاتاكانا.';

  @override
  String get kanaFontDigital => 'رقمي';

  @override
  String get kanaFontBrush => 'فرشاة';

  @override
  String get creditKana => 'خط الكانا';

  @override
  String get creditKanaBody =>
      'يُستخدم للهيراغانا والكاتاكانا، من مشروع M+ FONTS.';

  @override
  String get alreadyKnow => 'أعرف هذا';

  @override
  String learnMore(int n) {
    return 'تعلّم $n أخرى';
  }

  @override
  String get heavyDayNote =>
      'هذا كثير من الكانجي الجديدة في يوم واحد: ستتراكم المراجعات.';

  @override
  String examEntry(String level) {
    return 'أعرف $level: خض الاختبار';
  }

  @override
  String examTitle(String level) {
    return 'اختبار المستوى $level';
  }

  @override
  String get examIntro =>
      '35 سؤالاً، من 15 إلى 20 دقيقة تقريباً. للنجاح تحتاج إلى 80% إجمالاً ونصف كل قسم على الأقل. لا يمكن العودة إلى سؤال.';

  @override
  String get examStart => 'ابدأ الاختبار';

  @override
  String get examSecReading => 'القراءة';

  @override
  String get examSecWriting => 'الكتابة';

  @override
  String get examSecContext => 'الكلمات في السياق';

  @override
  String get examSecPassage => 'نصوص قصيرة';

  @override
  String get examAskReading => 'كيف تُقرأ الكلمة المسطّرة؟';

  @override
  String get examAskWriting => 'كيف تُكتب الكلمة المسطّرة؟';

  @override
  String get examAskContext => 'أي كلمة تكمل الجملة؟';

  @override
  String get examAskPassage => 'اقرأ وأجب.';

  @override
  String get examNext => 'التالي';

  @override
  String get examFinish => 'إنهاء';

  @override
  String get examPassed => 'لقد نجحت!';

  @override
  String examPassedBody(String level) {
    return 'المستوى التالي مفتوح. تُعدّ الكانجي حتى $level معروفة وستعود للمراجعة تدريجياً، أما التي أخطأت فيها فستتعلمها.';
  }

  @override
  String get examFailed => 'ليس هذه المرة';

  @override
  String examRetry(String when) {
    return 'يمكنك المحاولة مجدداً $when.';
  }

  @override
  String get examWeak => 'وحدات تحتاج إلى تقوية';

  @override
  String get examLeaveTitle => 'الخروج من الاختبار؟';

  @override
  String get examLeaveBody => 'ستفقد إجاباتك.';

  @override
  String get examLeave => 'خروج';

  @override
  String examCooldown(String when) {
    return 'يعود اختبار المستوى $when.';
  }

  @override
  String skipTitle(String level) {
    return 'انتقل مباشرة إلى $level';
  }

  @override
  String skipBody(String level) {
    return 'هل تعرف كل ما حتى $level؟ خض اختباره. إذا نجحت تُعدّ تلك الكانجي معروفة ويصبح المستوى التالي لك.';
  }

  @override
  String skipExam(String level) {
    return 'خض اختبار $level';
  }

  @override
  String get examWeakKanji => 'كانجي تحتاج إلى مراجعة';

  @override
  String get certificate => 'شهادة';

  @override
  String get certName => 'اسمك (اختياري)';

  @override
  String get certThisIs => 'هذه الشهادة لـ';

  @override
  String get certFor => 'لاجتياز اختبار المستوى';

  @override
  String certScore(int score, int total) {
    return '$score من $total إجابات صحيحة';
  }

  @override
  String get certDisclaimer =>
      'شهادة من تطبيق Kippu، وليست اختبار JLPT الرسمي.';

  @override
  String certShareText(String level) {
    return 'اجتزت اختبار $level في Kippu!';
  }

  @override
  String get share => 'مشاركة';

  @override
  String get shareAchievement => 'مشاركة الإنجاز';

  @override
  String get shareFailed => 'تعذّرت مشاركة الصورة من هذا الجهاز.';

  @override
  String get sectionAchievements => 'الإنجازات';

  @override
  String certOfLevel(String level) {
    return 'شهادة $level';
  }

  @override
  String get widgetTitle => 'أداة كانجي اليوم';

  @override
  String get widgetHint => 'تضع كانجي اليوم على شاشتك الرئيسية.';

  @override
  String get add => 'إضافة';

  @override
  String get widgetManual =>
      'أضفها من الشاشة الرئيسية: اضغط مطولاً على مكان فارغ واختر الأدوات.';

  @override
  String get celebrations => 'الاحتفالات';

  @override
  String get celebrationsHint => 'رسوم متحركة عند بلوغ هدف.';

  @override
  String get celebrateContinue => 'متابعة';

  @override
  String get celReviewTitle => 'تذكرة اليوم خُتمت!';

  @override
  String celReviewDetail(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الإجابات في هذه الجلسة: $count.',
      one: 'إجابة واحدة في هذه الجلسة.',
    );
    return '$_temp0';
  }

  @override
  String get celQuizTitle => 'اجتزت الوحدة!';

  @override
  String celQuizDetail(String module) {
    return 'قرأت قصة «$module» كاملة.';
  }

  @override
  String celExamTitle(String level) {
    return 'اجتزت $level!';
  }

  @override
  String get celExamDetail => 'المحطة التالية: المستوى الأعلى. شهادتك جاهزة.';

  @override
  String get celKanaTitle => 'أنهيت التحدي!';

  @override
  String celKanaDetail(String time) {
    return 'وقتك: $time.';
  }

  @override
  String get celRecordTitle => 'رقم قياسي جديد!';

  @override
  String celRecordDetail(String time) {
    return 'أفضل وقت لك: $time.';
  }

  @override
  String celStreakTitle(int count) {
    return '$count أيام متتالية!';
  }

  @override
  String get celStreakDetail => 'بالتدرّج والمثابرة تصل.';

  @override
  String get practiceReview => 'راجع هذه الكانجي';

  @override
  String get practiceTitle => 'مراجعة';

  @override
  String get practiceNote => 'مراجعة فقط: لا يتغير جدولك.';

  @override
  String practiceGroup(int number) {
    return 'المجموعة $number';
  }

  @override
  String get practiceDone => 'انتهى التدريب';

  @override
  String practiceSummary(int total, int missed) {
    return 'تدربت على $total، وتحتاج $missed إلى انتباه.';
  }

  @override
  String practiceMissed(int count) {
    return 'التي أخطأت فيها فقط ($count)';
  }

  @override
  String get practiceAgain => 'تدرّب مجددًا';

  @override
  String get practiceBack => 'رجوع';

  @override
  String get levelHint =>
      'ألغِ تحديد ما لا تريد دراسته الآن. يبقى تقدمك محفوظًا.';

  @override
  String levelDue(int reviews, int fresh) {
    return 'للمراجعة: $reviews · جديد: $fresh';
  }

  @override
  String levelReview(int count) {
    return 'لا شيء مستحق: راجع المحدد ($count)';
  }

  @override
  String get quizKnow => 'أعرف هذه الوحدة: ابدأ الاختبار';

  @override
  String get breakTitle => 'انتهت المراجعة';

  @override
  String breakNext(int count) {
    return 'والآن إلى كانجي اليوم الجديدة: $count';
  }

  @override
  String get breakRight => 'صحيحة';

  @override
  String get breakWrong => 'خاطئة';

  @override
  String get breakGo => 'هيا';

  @override
  String get reviewsLabel => 'المراجعات';

  @override
  String rightWrong(int right, int wrong) {
    return '$right صحيحة · $wrong خاطئة';
  }

  @override
  String get tutSkip => 'تخطٍّ';

  @override
  String get tutNext => 'التالي';

  @override
  String get tutStart => 'ابدأ';

  @override
  String get tutWelcomeTitle => 'يسعدنا وجودك';

  @override
  String get tutWelcomeBody =>
      'تعلّم اليابانية رحلة، وKippu تذكرتك: فكلمة きっぷ (kippu) تعني ذلك تمامًا. بلا استعجال ودون أي معرفة مسبقة.';

  @override
  String get tutCardTitle => 'كيف تستخدم البطاقة';

  @override
  String get tutCardFlip =>
      'انظر إلى الكانجي وحاول تذكّره، ثم المس البطاقة لترى الإجابة.';

  @override
  String get tutCardThrow =>
      'اسحب إلى اليمين إن تذكّرت، وإلى اليسار إن لم تتذكّر.';

  @override
  String get tutCardMore =>
      'اسحب لأعلى لتخطي البطاقة ولأسفل للتراجع عن آخر إجابة.';

  @override
  String get tutRepeatTitle => 'لماذا تعود الكانجي';

  @override
  String get tutRepeatBody =>
      'تعود الكانجي الجديدة في اليوم نفسه، ثم بعد يوم و3 و7 أيام. بعدها تطول الفترات: أسابيع ثم شهور.';

  @override
  String get tutRepeatMiss => 'أخطأت؟ لا بأس: تعود بعد دقائق وتبدأ من جديد.';

  @override
  String get tutUseTitle => 'الاستخدام الموصى به';

  @override
  String get tutUseDaily =>
      'أكمل الجلسة مرة في اليوم: المراجعات أولًا ثم الكانجي الجديدة. وإذا امتلأ اليوم بالمراجعات قلّت الجديدة.';

  @override
  String get tutUseHonest =>
      'كن صادقًا. إن تردّدت ولم تأتِ الإجابة فاسحب إلى اليسار، فبهذا ينجح التكرار.';

  @override
  String get tutUseForgiven => 'فاتك يوم؟ يُغتفر لك يوم واحد.';

  @override
  String get tutToday => 'اليوم';

  @override
  String get tutNew => 'جديدة يوميًا';

  @override
  String get tutReviews => 'مراجعات كحد أقصى';

  @override
  String get tutMoreTitle => 'وهناك المزيد';

  @override
  String get tutMoreModules =>
      'افتح N5 لترى الوحدات وتختار ما تدرسه وتؤدي اختباراتها. تعرفها سلفًا؟ أدِّ الامتحان وتقدّم.';

  @override
  String get tutMoreKana =>
      'دوجو الكانا يعلّمك الهيراغانا والكاتاكانا. إن كنت لا تقرؤها بعد فابدأ منه.';

  @override
  String get tutMoreSettings =>
      'من الإعدادات تغيّر عدد الكانجي يوميًا والمظهر والصوت.';

  @override
  String get tutReplay => 'الدليل التعليمي';

  @override
  String get tutReplayHint => 'كيف يعمل التطبيق، مرة أخرى.';

  @override
  String get kanaHelpTitle => 'ما الفرق بين الهيراغانا والكاتاكانا؟';

  @override
  String get kanaHelpSame =>
      'هما طريقتان لكتابة الأصوات نفسها: あ و ア كلاهما \"a\". وليس لأي منهما معنى في ذاته بخلاف الكانجي.';

  @override
  String get kanaHelpHira =>
      'أشكال مستديرة. للكلمات اليابانية وللقواعد التي تربط الجملة.';

  @override
  String get kanaHelpKata =>
      'أشكال حادة. للكلمات الدخيلة والأسماء الأجنبية والأصوات والتوكيد.';

  @override
  String get kanaHelpStart => 'ابدأ بالهيراغانا، فهي في كل مكان.';

  @override
  String get guideTitle => 'دليل اليابانية';

  @override
  String get guideStart => 'البداية';

  @override
  String get guideWriting => 'الكتابة';

  @override
  String get guideGrammar => 'قواعد أساسية';

  @override
  String get guideAdvanced => 'مستوى متقدم';

  @override
  String get askKanaTitle => 'هل تقرأ الهيراغانا والكاتاكانا؟';

  @override
  String get askKanaBody =>
      'هما \"أبجديتا\" اليابانية، وكل ما عداهما يقوم عليهما.';

  @override
  String get askKanaNo => 'ليس بعد';

  @override
  String get askKanaNoHint => 'ابدأ بالهيراغانا مع الروماجي للمساعدة.';

  @override
  String get askKanaYes => 'نعم، أقرؤها';

  @override
  String get askKanaYesHint => 'انتقل مباشرة إلى الكانجي.';

  @override
  String get pathStamp => 'الخطوة الأولى';

  @override
  String get pathTitle => 'ابدأ بالهيراغانا';

  @override
  String pathProgress(int done, int total) {
    return 'تعلمت $done من $total';
  }

  @override
  String get pathContinue => 'دروس الهيراغانا';

  @override
  String get pathSkip => 'تخطَّ إلى الكانجي';

  @override
  String get pathAsk => 'الكانجي قبل الهيراغانا؟';

  @override
  String get pathAskBody =>
      'القراءات تُكتب بالكانا، لذا فإتمام الهيراغانا أولًا يسهّل الكانجي كثيرًا. وإن أردت الانتقال الآن فسيساعدك الروماجي.';

  @override
  String get romajiSetting => 'روماجي';

  @override
  String get romajiSettingHint =>
      'حروف لاتينية تحت القراءات. أوقفه حين تقرأ الكانا جيدًا.';

  @override
  String get tutMoreGuide => 'زر (!) يشرح اليابانية من الأساسيات متى شئت.';

  @override
  String get guideHistory => 'التاريخ';

  @override
  String get guideSounds => 'النطق';

  @override
  String get guideForeign => 'كلمات دخيلة';

  @override
  String get guideCuriosities => 'طرائف';

  @override
  String guideNext(String section) {
    return 'التالي: $section';
  }

  @override
  String get introChapterWelcome => 'أهلًا';

  @override
  String get introChapterYou => 'عنك';

  @override
  String get introChapterHow => 'طريقة العمل';

  @override
  String get introChapterGo => 'كل شيء جاهز';

  @override
  String get introRouteTitle => 'رحلتك';

  @override
  String get introRouteBody =>
      'ثلاث محطات، واحدة تلو الأخرى. تكفي دقائق قليلة كل يوم.';

  @override
  String get introStopSounds => 'الأصوات';

  @override
  String get introStopSoundsHint => 'الهيراغانا والكاتاكانا، كتابتا الأصوات.';

  @override
  String get introStopKanji => 'الكانجي';

  @override
  String get introStopKanjiHint =>
      'من N5 فصاعدًا، قليل من الجديد يوميًا مع مراجعة في وقتها.';

  @override
  String get introStopLanguage => 'اللغة';

  @override
  String get introStopLanguageHint =>
      'النطق والتاريخ والقواعد والطرائف، في الزر (!).';

  @override
  String get introBonVoyage => 'رحلة موفقة';

  @override
  String get kanaLessonIntro =>
      'في اليابانية 46 صوتًا أساسيًا، وكل رمز كانا هو واحد منها. كل درس سطر واحد من الجدول: انظر إلى الرمز، واستمع إليه، ثم تدرّب. يكفي سطر أو سطران في اليوم. انطق كل صوت بصوت عالٍ، وفي اليوم التالي ابدأ بمراجعة سريعة.';

  @override
  String get kanaTipShi => 'تُنطق shi، مثل «شي».';

  @override
  String get kanaTipChi => 'تُنطق chi، مثل «تشي».';

  @override
  String get kanaTipTsu => 'تُنطق tsu: صوت «ts» ثم «و» قصيرة.';

  @override
  String get kanaTipFu =>
      'تُنطق fu لكن بخفة: انفخ بين الشفتين دون أن تلمس الأسنان.';

  @override
  String get kanaTipHa =>
      'تُنطق ha. وحين تكون أداة تحدّد الموضوع تُنطق wa: watashi wa.';

  @override
  String get kanaTipHe => 'تُنطق he. وحين تكون أداة الاتجاه تُنطق e.';

  @override
  String get kanaTipWo =>
      'تُنطق o مثل お. ولا تظهر تقريبًا إلا أداةً تحدّد المفعول به: hon o yomu.';

  @override
  String get kanaTipN =>
      'الرمز الوحيد الذي ليس حركة ولا حرفًا مع حركة. صوت أنفي كالنون أو الميم، ويستغرق وحدة كاملة.';

  @override
  String get kanaTipJi => 'تُنطق じ وぢ كلتاهما ji، وستصادف じ في الغالب.';

  @override
  String get kanaTipZu => 'تُنطق ず وづ كلتاهما zu، وستصادف ず في الغالب.';

  @override
  String get kanaMarkDakuten =>
      'الشرطتان ゛ (تن-تن) تجعلان الصوت يهتز في الحنجرة.';

  @override
  String get kanaMarkHandakuten =>
      'الدائرة الصغيرة ゜ (مارو) تحوّل صوت h إلى p.';

  @override
  String kanaSameAs(String kana) {
    return 'الصوت نفسه كما في $kana';
  }

  @override
  String get guideStudy => 'طريقة الدراسة';

  @override
  String kanaOrigin(String kanji) {
    return 'نشأ من الكانجي $kanji';
  }

  @override
  String get kanaStrokes => 'ترتيب الخطوط';

  @override
  String get kanaReadTitle => 'القراءة';

  @override
  String get kanaReadBlurb => 'نصوص قصيرة مكتوبة بالكانا فقط. اقرأها ثم تحقق.';

  @override
  String get kanaReadSound => 'النطق';

  @override
  String get kanaReadMeaning => 'المعنى';

  @override
  String get kanaExamTitle => 'اختبار الكانا';

  @override
  String get kanaExamBlurb =>
      '24 سؤالًا عن الهيراغانا والكاتاكانا. أجب عن 20 بشكل صحيح لتنجح.';

  @override
  String get kanaExamAskSound => 'ما هذا الصوت؟';

  @override
  String kanaExamAskKana(String sound) {
    return 'أي كانا هو “$sound”؟';
  }

  @override
  String get kanaExamAskWord => 'كيف تُقرأ هذه الكلمة؟';

  @override
  String kanaExamProgress(int n, int total) {
    return 'السؤال $n من $total';
  }

  @override
  String kanaExamPassedText(int score, int total) {
    return 'نجحت: $score من $total. صرت تقرأ الكانا!';
  }

  @override
  String kanaExamFailedText(int score, int total, int need) {
    return '$score من $total. تحتاج إلى $need لتنجح: راجع الدروس وحاول مجددًا.';
  }

  @override
  String get kanaExamRetry => 'حاول مجددًا';

  @override
  String get kanaExamDone => 'تم';

  @override
  String get kanaExamPassedBadge => 'ناجح';
}
