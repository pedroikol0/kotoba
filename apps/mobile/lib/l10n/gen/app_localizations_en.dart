// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelElementary => 'Elementary';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String get levelPreAdvanced => 'Pre-advanced';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String get shelves => 'Shelves';

  @override
  String get settings => 'Settings';

  @override
  String get credits => 'Credits';

  @override
  String get slowAndSteady => 'Slow and steady.';

  @override
  String get tagline => 'Learn. Japanese.';

  @override
  String get today => 'Today';

  @override
  String get reviewsDueNewKanji => 'Reviews due  +  new kanji';

  @override
  String get startSession => 'Start session';

  @override
  String get allDoneToday => 'All done for today';

  @override
  String allDoneNext(String when) {
    return 'All done  ·  next $when';
  }

  @override
  String get seen => 'Seen';

  @override
  String get known => 'Known';

  @override
  String get reviews => 'Reviews';

  @override
  String get weekMon => 'Mon';

  @override
  String get weekTue => 'Tue';

  @override
  String get weekWed => 'Wed';

  @override
  String get weekThu => 'Thu';

  @override
  String get weekFri => 'Fri';

  @override
  String get weekSat => 'Sat';

  @override
  String get weekSun => 'Sun';

  @override
  String daysInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Days in a row',
      one: 'Day in a row',
    );
    return '$_temp0';
  }

  @override
  String get missedDayForgiven => 'One missed day is forgiven.';

  @override
  String get kanjiOfTheDay => 'Kanji of the day';

  @override
  String strokeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n strokes',
      one: '1 stroke',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'Coming soon';

  @override
  String jlptLevel(String level) {
    return 'JLPT $level';
  }

  @override
  String get undoLastAnswer => 'Undo last answer';

  @override
  String get gestureHint => '↑ skip   ↓ undo';

  @override
  String get swipeToAnswer => 'Drag the card';

  @override
  String get phaseNew => 'New';

  @override
  String get phaseLearning => 'Learning';

  @override
  String get phaseReview => 'Review';

  @override
  String get phaseRelearning => 'Relearning';

  @override
  String get nothingDue => 'Nothing due';

  @override
  String get sessionComplete => 'Session complete';

  @override
  String get answersLabel => 'Answers';

  @override
  String answeredSummary(int n, int newCount) {
    String _temp0 = intl.Intl.pluralLogic(
      newCount,
      locale: localeName,
      other: ' · $newCount new',
      zero: '',
    );
    return '$n$_temp0';
  }

  @override
  String get nextLabel => 'Next';

  @override
  String get nothingScheduled => 'nothing scheduled';

  @override
  String get backToShelves => 'Back to shelves';

  @override
  String remainingLeft(int n) {
    return '$n left';
  }

  @override
  String lockedPassQuiz(String name) {
    return 'Pass the \"$name\" quiz to unlock more kanji.';
  }

  @override
  String get tapToReveal => 'Tap to reveal';

  @override
  String get detailsAndStrokeOrder => 'Details and stroke order';

  @override
  String get labelOn => 'On';

  @override
  String get labelKun => 'Kun';

  @override
  String get strokesLabel => 'Strokes';

  @override
  String get wordLabel => 'Word';

  @override
  String get ratingAgain => 'Again';

  @override
  String get ratingGood => 'Good';

  @override
  String get listen => 'Listen';

  @override
  String get flipCard => 'Flip card';

  @override
  String get skipCard => 'Skip card';

  @override
  String get undoAnswer => 'Undo';

  @override
  String cardFrontLabel(String kanji) {
    return 'Card for $kanji. Double tap to reveal the answer.';
  }

  @override
  String durMinutes(String n) {
    return '${n}m';
  }

  @override
  String durHours(String n) {
    return '${n}h';
  }

  @override
  String durDays(String n) {
    return '${n}d';
  }

  @override
  String durMonths(String n) {
    return '${n}mo';
  }

  @override
  String durYears(String n) {
    return '${n}y';
  }

  @override
  String get whenNow => 'now';

  @override
  String whenInMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'in $n minutes',
      one: 'in 1 minute',
    );
    return '$_temp0';
  }

  @override
  String whenTodayAt(String time) {
    return 'today at $time';
  }

  @override
  String get whenTomorrow => 'tomorrow';

  @override
  String whenInDays(int n) {
    return 'in $n days';
  }

  @override
  String get sectionMeanings => 'Meanings';

  @override
  String get sectionReadings => 'Readings';

  @override
  String get sectionCommonWords => 'Common words';

  @override
  String get sectionExamples => 'Examples';

  @override
  String get tapKanjiHint => 'Tap any kanji for its reading and meaning.';

  @override
  String get sectionStrokeOrder => 'Stroke order';

  @override
  String get infoRadical => 'Radical';

  @override
  String get infoCode => 'Code';

  @override
  String get onyomi => 'On\'yomi';

  @override
  String get kunyomi => 'Kun\'yomi';

  @override
  String get noWords => 'No words listed';

  @override
  String get noExamples => 'No examples listed';

  @override
  String get noStrokeData => 'No stroke data for this kanji';

  @override
  String tatoebaNumber(String id) {
    return 'Tatoeba #$id';
  }

  @override
  String get replay => 'Replay';

  @override
  String get romaji => 'Romaji';

  @override
  String get meaningLabel => 'Meaning';

  @override
  String get usualReadings => 'Usual readings';

  @override
  String readAsPartOf(String word) {
    return 'read as part of $word';
  }

  @override
  String get noDataForKanji => 'No data for this kanji.';

  @override
  String get modulesTitle => 'Modules';

  @override
  String get modulesBlurb =>
      'Learn the kanji of a module, then pass its quiz to open the next one.';

  @override
  String get testModeBanner => 'Test mode · open every quiz now';

  @override
  String get resetQuizResults => 'Reset quiz results';

  @override
  String studyLevelKanji(String level) {
    return 'Study $level kanji';
  }

  @override
  String kanjiLearned(int seen, int total) {
    return '$seen / $total kanji learned';
  }

  @override
  String lockedPassFirst(String name) {
    return 'Locked · pass \"$name\" first';
  }

  @override
  String learnMoreToUnlock(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Learn $n more kanji to unlock the quiz',
      one: 'Learn 1 more kanji to unlock the quiz',
    );
    return '$_temp0';
  }

  @override
  String quizPassed(int best) {
    return 'Passed $best/6 · try another story';
  }

  @override
  String quizBest(int best, int need) {
    return 'Best $best/6 · need $need · try again';
  }

  @override
  String quizTake(int need) {
    return 'Take the quiz · need $need/6';
  }

  @override
  String quizTitle(String name) {
    return 'Quiz · $name';
  }

  @override
  String get seeResult => 'See result';

  @override
  String get questionRead => 'How is this read?';

  @override
  String get questionWord => 'Which word is this?';

  @override
  String get questionMeaning => 'What does this mean?';

  @override
  String get modulePassed => 'Module passed';

  @override
  String get notYet => 'Not yet';

  @override
  String get lastModuleOfLevel => 'That was the last module of this level.';

  @override
  String get nextModuleOpen => 'The next module is open.';

  @override
  String needToPass(int n) {
    return 'You need $n to pass. Read the story below, then try again with a new one.';
  }

  @override
  String get theStory => 'The story';

  @override
  String get theWords => 'The words';

  @override
  String get backToModules => 'Back to modules';

  @override
  String get tryNewStory => 'Try a new story';

  @override
  String get creditsIntro =>
      'Kippu stands on open data made by other people. Thank you to all of them.';

  @override
  String get creditsLicenceNote =>
      'Content derived from CC BY-SA sources stays under the same licence. The app code is MIT.';

  @override
  String get creditKanjiWords => 'Kanji and words';

  @override
  String get creditKanjiWordsBody =>
      'Electronic Dictionary Research and Development Group, served through kanjiapi.dev.';

  @override
  String get creditStrokeOrder => 'Stroke order';

  @override
  String get creditStrokeBody => 'Ulrich Apel and contributors.';

  @override
  String get creditSentences => 'Example sentences';

  @override
  String get creditSentencesBody =>
      'Sentences and translations written by Tatoeba contributors. Each sentence shows its Tatoeba number.';

  @override
  String get creditTypeface => 'Typeface';

  @override
  String get creditTypefaceBody => 'Fontworks Inc. and contributors.';

  @override
  String get creditMono => 'Monospaced type';

  @override
  String get creditMonoBody => 'IBM Corp. and contributors.';

  @override
  String get creditSrs => 'Spaced repetition';

  @override
  String get creditSrsBody =>
      'The scheduling algorithm by Jarrett Ye and the open-spaced-repetition project, reimplemented here from its published description.';

  @override
  String get voiceTitle => 'Voice';

  @override
  String get voiceHint => 'Tap one to hear it and pick it.';

  @override
  String get noJapaneseVoices => 'No Japanese voices found on this device.';

  @override
  String get onlineVoice => 'online voice';

  @override
  String get voiceAutomatic => 'Automatic';

  @override
  String get loadErrorTitle => 'Couldn\'t load the kanji';

  @override
  String get loadErrorBody =>
      'Something went wrong reading the study data. Try again; if it keeps happening, close the app and open it again.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get sectionLook => 'Look';

  @override
  String get sectionStudy => 'Study';

  @override
  String get sectionCard => 'Card';

  @override
  String get sectionData => 'Your data';

  @override
  String get sectionAbout => 'About';

  @override
  String get language => 'Language';

  @override
  String get languageHint =>
      'Buttons, menus, kanji meanings and the N5 modules. Example sentences and most words above N5 stay in English.';

  @override
  String get languageSystem => 'System';

  @override
  String get theme => 'Theme';

  @override
  String get themePaper => 'Paper';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get themeHintPaper => 'Black ink on white paper.';

  @override
  String get themeHintDark =>
      'Light ink on a dark sheet, easy on the eyes at night.';

  @override
  String get themeHintSystem =>
      'Follows your device: paper by day, dark at night.';

  @override
  String get textSize => 'Text size';

  @override
  String get textSizeHint => 'Makes every text in the app larger or smaller.';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeNormal => 'Normal';

  @override
  String get sizeLarge => 'Large';

  @override
  String get sizeHuge => 'Huge';

  @override
  String get newPerDay => 'New kanji per day';

  @override
  String get newPerDayHint => 'How many kanji you start each day.';

  @override
  String get reviewsPerDay => 'Reviews per day';

  @override
  String get reviewsPerDayHint =>
      'What is left waits for tomorrow. Fewer new kanji come while the day is full.';

  @override
  String get limitAll => 'All';

  @override
  String get cardOrder => 'Card order';

  @override
  String get cardOrderHint => 'What a session starts with.';

  @override
  String get orderDueFirst => 'Reviews first';

  @override
  String get orderNewFirst => 'New first';

  @override
  String get orderMixed => 'Mixed';

  @override
  String get targetMemory => 'Target memory';

  @override
  String get targetMemoryHigh =>
      'Remember almost everything, with many more reviews.';

  @override
  String get targetMemoryMid => 'Balanced: the recommended setting.';

  @override
  String get targetMemoryLow => 'Fewer reviews; you will forget a bit more.';

  @override
  String get missedReturns => 'Missed card returns in';

  @override
  String get missedReturnsHint =>
      'Minutes before a card you got wrong comes back.';

  @override
  String get autoPlay => 'Read aloud on reveal';

  @override
  String get autoPlayHint => 'Plays the reading when you turn the card over.';

  @override
  String get showIntervals => 'Show next review time';

  @override
  String get showIntervalsHint => 'The 10m / 4d under each answer.';

  @override
  String get gestureHints => 'Gesture hints';

  @override
  String get gestureHintsHint =>
      'The skip / undo / flip reminder under the card.';

  @override
  String get vibration => 'Vibration';

  @override
  String get vibrationHint => 'A small buzz on taps and swipes.';

  @override
  String get reduceMotion => 'Reduce motion';

  @override
  String get reduceMotionHint => 'Turns the card over instantly.';

  @override
  String get choose => 'Choose';

  @override
  String get copy => 'Copy';

  @override
  String get paste => 'Paste';

  @override
  String get reset => 'Reset';

  @override
  String get erase => 'Erase';

  @override
  String get cancel => 'Cancel';

  @override
  String get restore => 'Restore';

  @override
  String get copyBackup => 'Copy backup';

  @override
  String get copyBackupHint =>
      'Puts all your progress on the clipboard as text.';

  @override
  String get restoreBackup => 'Restore backup';

  @override
  String get restoreBackupHint =>
      'Replaces your progress with a copied backup.';

  @override
  String get resetSettings => 'Reset settings';

  @override
  String get resetSettingsHint => 'Back to the defaults. Progress is kept.';

  @override
  String get eraseProgress => 'Erase all progress';

  @override
  String get eraseProgressHint =>
      'Deletes every card, the streak and quiz results.';

  @override
  String get backupCopied => 'Backup copied. Paste it somewhere safe.';

  @override
  String get noBackupOnClipboard => 'The clipboard has no Kippu backup.';

  @override
  String get restoreTitle => 'Restore this backup?';

  @override
  String get restoreBody => 'Your current progress will be replaced.';

  @override
  String restoredCards(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Restored $n cards.',
      one: 'Restored 1 card.',
    );
    return '$_temp0';
  }

  @override
  String get resetSettingsTitle => 'Reset settings?';

  @override
  String get resetSettingsBody => 'Every option goes back to its default.';

  @override
  String get settingsWereReset => 'Settings reset.';

  @override
  String get eraseTitle => 'Erase all progress?';

  @override
  String get eraseBody =>
      'This cannot be undone. Copy a backup first if you might want it back.';

  @override
  String get progressErased => 'Progress erased.';

  @override
  String get designAssets => 'Design assets';

  @override
  String get designAssetsHint => 'Logo, colours and card pieces for artwork.';

  @override
  String get open => 'Open';

  @override
  String get kanaDojo => 'Kana dojo';

  @override
  String get kanaOptional => 'optional';

  @override
  String kanaMastered(int seen, int total) {
    return '$seen/$total known';
  }

  @override
  String get hiragana => 'Hiragana';

  @override
  String get katakana => 'Katakana';

  @override
  String get kanaDakuten => 'Include dakuten (が ぱ)';

  @override
  String get timeAttack => 'Time attack';

  @override
  String get timeAttackBlurb =>
      'Every kana, as fast as you can. A mistake costs 5 seconds.';

  @override
  String get kanaChartHint => 'Tap a kana to hear it. ▶ practises a row.';

  @override
  String get kanaPracticeRow => 'Practise row';

  @override
  String get kanaStudyHint => 'Tap the circle to hear it.';

  @override
  String get kanaStart => 'Start';

  @override
  String get kanaTap => 'Tap';

  @override
  String get kanaType => 'Type';

  @override
  String get kanaTypeHint => 'type the reading';

  @override
  String get kanaPickOne => 'Pick at least one.';

  @override
  String get kanaNoBest => 'No record yet.';

  @override
  String kanaBest(String time) {
    return 'Best: $time';
  }

  @override
  String kanaLeft(int n) {
    return '$n left';
  }

  @override
  String get kanaPenalty => '+5s';

  @override
  String get kanaNewRecord => 'New record';

  @override
  String kanaMistakes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mistakes',
      one: '1 mistake',
      zero: 'No mistakes',
    );
    return '$_temp0';
  }

  @override
  String get kanaPlayAgain => 'Play again';

  @override
  String get kanaBackToDojo => 'Back to dojo';

  @override
  String get kanaLearn => 'Learn';

  @override
  String get kanaLearnBlurb =>
      'One line at a time: see it, hear it, then practise.';

  @override
  String get kanaPracticeMix =>
      'Includes a few kana from earlier lines that still need work.';

  @override
  String get kanaLineKnown =>
      'You know this line. Come back to it tomorrow to keep it fresh.';

  @override
  String get kanaLineNotYet =>
      'Not firm yet. One more round with no mistakes and it is yours.';

  @override
  String get kanaMore => 'More';

  @override
  String get kanaLess => 'Less';

  @override
  String kanaKnownOf(int known, int total) {
    return '$known of $total known';
  }

  @override
  String get kanaLearnHint =>
      'Tap a line to open it. Everything is on this page.';

  @override
  String get kanaShowTable => 'Show the kana table';

  @override
  String get kanaHideTable => 'Hide the table';

  @override
  String get kanaNext => 'Next';

  @override
  String get kanaPrevious => 'Previous';

  @override
  String get kanaPractise => 'Practise';

  @override
  String get kanaNextRow => 'Next line';

  @override
  String get onDefinition =>
      'The reading that came from Chinese. Mostly used when kanji are joined into one word. Written here in katakana.';

  @override
  String get kunDefinition =>
      'The native Japanese reading. Mostly used when the kanji stands alone or is followed by hiragana. Written here in hiragana.';

  @override
  String get notebook => 'Notebook';

  @override
  String get saveWord => 'Save to notebook';

  @override
  String get savedRemove => 'Saved — remove';

  @override
  String get removeWord => 'Remove';

  @override
  String get notebookEmpty =>
      'No words yet. Tap a word in a story, or the bookmark next to a word, to keep it here.';

  @override
  String get newKanji => 'New kanji';

  @override
  String get tapWordsHint => 'Tap any word to see what it means.';

  @override
  String get undoRestore => 'Undo last restore';

  @override
  String get undoRestoreHint =>
      'Brings back the progress you had before restoring.';

  @override
  String get undoRestoreBody =>
      'Anything studied since the restore will be lost.';

  @override
  String get undoRestoreDone => 'Your earlier progress is back.';

  @override
  String takeQuiz(String name) {
    return 'Take the quiz: $name';
  }

  @override
  String get finishN5First => 'Finish N5 or take the exam';

  @override
  String levelLockedNote(String level) {
    return 'Pass every N5 quiz to open new $level kanji.';
  }

  @override
  String get newLimitReached => 'You have already started today\'s new kanji.';

  @override
  String get kanaFont => 'Kana typeface';

  @override
  String get kanaFontHint => 'The shapes of hiragana and katakana.';

  @override
  String get kanaFontDigital => 'Digital';

  @override
  String get kanaFontBrush => 'Brush';

  @override
  String get creditKana => 'Kana typeface';

  @override
  String get creditKanaBody =>
      'Used for hiragana and katakana, by the M+ FONTS project.';

  @override
  String get alreadyKnow => 'I already know this one';

  @override
  String learnMore(int n) {
    return 'Learn $n more';
  }

  @override
  String get heavyDayNote =>
      'That is a lot of new kanji for one day: the reviews will pile up.';

  @override
  String examEntry(String level) {
    return 'I already know $level: take the exam';
  }

  @override
  String examTitle(String level) {
    return '$level level exam';
  }

  @override
  String get examIntro =>
      '35 questions, about 15 to 20 minutes. To pass you need 80% overall and at least half of each part. You cannot go back to a question.';

  @override
  String get examStart => 'Start the exam';

  @override
  String get examSecReading => 'Reading';

  @override
  String get examSecWriting => 'Writing';

  @override
  String get examSecContext => 'Words in context';

  @override
  String get examSecPassage => 'Short texts';

  @override
  String get examAskReading => 'How is the underlined word read?';

  @override
  String get examAskWriting => 'How is the underlined word written?';

  @override
  String get examAskContext => 'Which word completes the sentence?';

  @override
  String get examAskPassage => 'Read and answer.';

  @override
  String get examNext => 'Next';

  @override
  String get examFinish => 'Finish';

  @override
  String get examPassed => 'You passed!';

  @override
  String examPassedBody(String level) {
    return 'The next level is open. The kanji up to $level count as known and will come back for review little by little; the ones you missed will be taught.';
  }

  @override
  String get examFailed => 'Not this time';

  @override
  String examRetry(String when) {
    return 'You can try again $when.';
  }

  @override
  String get examWeak => 'Modules to work on';

  @override
  String get examLeaveTitle => 'Leave the exam?';

  @override
  String get examLeaveBody => 'Your answers will be lost.';

  @override
  String get examLeave => 'Leave';

  @override
  String examCooldown(String when) {
    return 'Level exam available again $when.';
  }

  @override
  String skipTitle(String level) {
    return 'Skip to $level';
  }

  @override
  String skipBody(String level) {
    return 'Already know everything up to $level? Take its exam. If you pass, those kanji count as known and the next level is yours.';
  }

  @override
  String skipExam(String level) {
    return 'Take the $level exam';
  }

  @override
  String get examWeakKanji => 'Kanji to review';

  @override
  String get certificate => 'Certificate';

  @override
  String get certName => 'Your name (optional)';

  @override
  String get certThisIs => 'This certificate belongs to';

  @override
  String get certFor => 'for passing the level exam';

  @override
  String certScore(int score, int total) {
    return '$score of $total correct';
  }

  @override
  String get certDisclaimer =>
      'A certificate of the Kippu app. It is not the official JLPT.';

  @override
  String certShareText(String level) {
    return 'I passed the $level exam on Kippu!';
  }

  @override
  String get share => 'Share';

  @override
  String get shareAchievement => 'Share achievement';

  @override
  String get shareFailed => 'This device could not share the image.';

  @override
  String get sectionAchievements => 'Achievements';

  @override
  String certOfLevel(String level) {
    return '$level certificate';
  }

  @override
  String get widgetTitle => 'Kanji of the day widget';

  @override
  String get widgetHint => 'Puts today’s kanji on your home screen.';

  @override
  String get add => 'Add';

  @override
  String get widgetManual =>
      'Add it from your home screen: hold an empty spot and choose Widgets.';

  @override
  String get celebrations => 'Celebrations';

  @override
  String get celebrationsHint => 'An animation when you reach a milestone.';

  @override
  String get celebrateContinue => 'Continue';

  @override
  String get celReviewTitle => 'Today’s ticket, punched!';

  @override
  String celReviewDetail(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count answers in this session.',
      one: '1 answer in this session.',
    );
    return '$_temp0';
  }

  @override
  String get celQuizTitle => 'Module passed!';

  @override
  String celQuizDetail(String module) {
    return 'You read the whole story of “$module”.';
  }

  @override
  String celExamTitle(String level) {
    return 'You passed $level!';
  }

  @override
  String get celExamDetail =>
      'Next stop: the level above. Your certificate is ready.';

  @override
  String get celKanaTitle => 'Challenge complete!';

  @override
  String celKanaDetail(String time) {
    return 'Your time: $time.';
  }

  @override
  String get celRecordTitle => 'New record!';

  @override
  String celRecordDetail(String time) {
    return 'Your best time: $time.';
  }

  @override
  String celStreakTitle(int count) {
    return '$count days in a row!';
  }

  @override
  String get celStreakDetail => 'Slow and steady gets there.';

  @override
  String get practiceReview => 'Review these kanji';

  @override
  String get practiceTitle => 'Review';

  @override
  String get practiceNote => 'Review only: your schedule does not change.';

  @override
  String practiceGroup(int number) {
    return 'Group $number';
  }

  @override
  String get practiceDone => 'Practice done';

  @override
  String practiceSummary(int total, int missed) {
    return '$total kanji practised, $missed to watch.';
  }

  @override
  String practiceMissed(int count) {
    return 'Only the ones I missed ($count)';
  }

  @override
  String get practiceAgain => 'Practise again';

  @override
  String get practiceBack => 'Back';

  @override
  String get levelHint =>
      'Untick what you do not want to study now. Your progress is kept.';

  @override
  String levelDue(int reviews, int fresh) {
    return '$reviews to review · $fresh new';
  }

  @override
  String levelReview(int count) {
    return 'Nothing due: review $count ticked';
  }

  @override
  String get quizKnow => 'I know this module: take the quiz';

  @override
  String get breakTitle => 'Reviews done';

  @override
  String breakNext(int count) {
    return 'Now for today\'s new kanji: $count';
  }

  @override
  String get breakRight => 'Right';

  @override
  String get breakWrong => 'Missed';

  @override
  String get breakGo => 'Let\'s go';

  @override
  String get reviewsLabel => 'Reviews';

  @override
  String rightWrong(int right, int wrong) {
    return '$right right · $wrong missed';
  }

  @override
  String get tutSkip => 'Skip';

  @override
  String get tutNext => 'Next';

  @override
  String get tutStart => 'Start';

  @override
  String get tutWelcomeTitle => 'So glad you are here';

  @override
  String get tutWelcomeBody =>
      'Learning Japanese is a journey, and Kippu is your ticket: きっぷ (kippu) means just that. No rush, and nothing to know beforehand.';

  @override
  String get tutCardTitle => 'The card';

  @override
  String get tutCardFlip =>
      'Look at the kanji, try to remember it, then tap to see the answer.';

  @override
  String get tutCardThrow =>
      'Drag right if you remembered, left if you did not.';

  @override
  String get tutCardMore =>
      'Swipe up to skip a card and down to undo your last answer.';

  @override
  String get tutRepeatTitle => 'Why it comes back';

  @override
  String get tutRepeatBody =>
      'A new kanji returns the same day, then 1, 3 and 7 days later. After that the gaps grow: weeks, then months.';

  @override
  String get tutRepeatMiss =>
      'Missed it? No problem: it comes back in a few minutes and starts over.';

  @override
  String get tutUseTitle => 'How to use it well';

  @override
  String get tutUseDaily =>
      'Once a day, do the whole session: reviews first, then the new kanji. If reviews fill the day, fewer new ones come.';

  @override
  String get tutUseHonest =>
      'Be honest. If you hesitated and it did not come, drag left: that is what makes the schedule work.';

  @override
  String get tutUseForgiven => 'Missed a day? Your streak forgives one.';

  @override
  String get tutToday => 'Today';

  @override
  String get tutNew => 'new a day';

  @override
  String get tutReviews => 'reviews at most';

  @override
  String get tutMoreTitle => 'There is more';

  @override
  String get tutMoreModules =>
      'Open N5 to see the modules, choose what to study and take their quizzes. Already know it? Take the exam and move on.';

  @override
  String get tutMoreKana =>
      'The kana dojo teaches hiragana and katakana. If you cannot read them yet, start there.';

  @override
  String get tutMoreSettings =>
      'In settings you change how many kanji a day, the look and the sound.';

  @override
  String get tutReplay => 'Tutorial';

  @override
  String get tutReplayHint => 'How the app works, once more.';

  @override
  String get kanaHelpTitle => 'Hiragana or katakana?';

  @override
  String get kanaHelpSame =>
      'They are two ways of writing the same sounds: あ and ア are both \"a\". Neither carries a meaning of its own, unlike kanji.';

  @override
  String get kanaHelpHira =>
      'Rounded shapes. For Japanese words and the grammar that ties a sentence together.';

  @override
  String get kanaHelpKata =>
      'Angular shapes. For words from other languages, foreign names, sounds and emphasis.';

  @override
  String get kanaHelpStart =>
      'Start with hiragana: you will see it everywhere.';

  @override
  String get guideTitle => 'Japanese guide';

  @override
  String get guideStart => 'First steps';

  @override
  String get guideWriting => 'Writing';

  @override
  String get guideGrammar => 'Basic grammar';

  @override
  String get guideAdvanced => 'Going further';

  @override
  String get askKanaTitle => 'Can you read hiragana and katakana?';

  @override
  String get askKanaBody =>
      'They are the two Japanese alphabets. Everything else builds on them.';

  @override
  String get askKanaNo => 'Not yet';

  @override
  String get askKanaNoHint => 'Start with hiragana, with romaji to help you.';

  @override
  String get askKanaYes => 'Yes, I can';

  @override
  String get askKanaYesHint => 'Go straight to the kanji.';

  @override
  String get pathStamp => 'First step';

  @override
  String get pathTitle => 'Start with hiragana';

  @override
  String pathProgress(int done, int total) {
    return '$done of $total learned';
  }

  @override
  String get pathContinue => 'Hiragana lessons';

  @override
  String get pathSkip => 'Skip to the kanji';

  @override
  String get pathAsk => 'Kanji before hiragana?';

  @override
  String get pathAskBody =>
      'Readings are written in kana, so finishing hiragana first makes kanji much easier. You can still go now: romaji will help.';

  @override
  String get romajiSetting => 'Romaji';

  @override
  String get romajiSettingHint =>
      'Latin letters under the readings. Turn it off once you read kana well.';

  @override
  String get tutMoreGuide =>
      'The (!) button explains Japanese, from the basics on, whenever you want.';

  @override
  String get guideHistory => 'History';

  @override
  String get guideSounds => 'Pronunciation';

  @override
  String get guideForeign => 'Foreign words';

  @override
  String get guideCuriosities => 'Curiosities';

  @override
  String guideNext(String section) {
    return 'Next: $section';
  }

  @override
  String get introChapterWelcome => 'Welcome';

  @override
  String get introChapterYou => 'About you';

  @override
  String get introChapterHow => 'How it works';

  @override
  String get introChapterGo => 'All set';

  @override
  String get introRouteTitle => 'Your journey';

  @override
  String get introRouteBody =>
      'Three stops, one at a time. A few minutes a day are enough.';

  @override
  String get introStopSounds => 'The sounds';

  @override
  String get introStopSoundsHint =>
      'Hiragana and katakana, the two sound alphabets.';

  @override
  String get introStopKanji => 'The kanji';

  @override
  String get introStopKanjiHint =>
      'From N5 on, a few new a day, reviewed at the right time.';

  @override
  String get introStopLanguage => 'The language';

  @override
  String get introStopLanguageHint =>
      'Pronunciation, history, grammar and curiosities, under the (!) button.';

  @override
  String get introBonVoyage => 'have a good trip';

  @override
  String get kanaLessonIntro =>
      'Japanese has 46 basic sounds, and each kana is one of them. Each lesson is one line of the table: see the kana, hear it, then practise. One or two lines a day is plenty. Say every sound out loud, and the next day start with a quick review.';

  @override
  String get kanaTipShi => 'Read \"shi\", like the start of \"sheep\".';

  @override
  String get kanaTipChi => 'Read \"chi\", like the start of \"cheese\".';

  @override
  String get kanaTipTsu =>
      'Read \"tsu\": the \"ts\" of \"cats\" and a short \"u\".';

  @override
  String get kanaTipFu =>
      'Read \"fu\", but soft: blow between the lips, without touching the teeth.';

  @override
  String get kanaTipHa =>
      'Read \"ha\". As the particle that marks the topic it is read \"wa\": watashi wa.';

  @override
  String get kanaTipHe =>
      'Read \"he\". As the particle for direction it is read \"e\".';

  @override
  String get kanaTipWo =>
      'Read \"o\", the same as お. It is used almost only as the particle that marks the object: hon o yomu.';

  @override
  String get kanaTipN =>
      'The only kana that is neither a vowel nor a consonant plus a vowel. It is a nasal sound, like \"n\" or \"m\", and takes a whole beat.';

  @override
  String get kanaTipJi =>
      'じ and ぢ are both read \"ji\". You will almost always meet じ.';

  @override
  String get kanaTipZu =>
      'ず and づ are both read \"zu\". You will almost always meet ず.';

  @override
  String get kanaMarkDakuten =>
      'The two strokes ゛ (ten-ten) make the sound buzz in the throat.';

  @override
  String get kanaMarkHandakuten =>
      'The small circle ゜ (maru) turns the h sound into p.';

  @override
  String kanaSameAs(String kana) {
    return 'Same sound as $kana';
  }

  @override
  String get guideStudy => 'How to study';

  @override
  String kanaOrigin(String kanji) {
    return 'Born from the kanji $kanji';
  }

  @override
  String get kanaStrokes => 'Stroke order';

  @override
  String get kanaReadTitle => 'Read';

  @override
  String get kanaReadBlurb =>
      'Short texts written only in kana. Read them, then check.';

  @override
  String get kanaReadSound => 'Sounds';

  @override
  String get kanaReadMeaning => 'Meaning';

  @override
  String get kanaExamTitle => 'Kana exam';

  @override
  String get kanaExamBlurb =>
      '24 questions on hiragana and katakana. Get 20 right to graduate.';

  @override
  String get kanaExamAskSound => 'What sound is this?';

  @override
  String kanaExamAskKana(String sound) {
    return 'Which kana is “$sound”?';
  }

  @override
  String get kanaExamAskWord => 'How is this word read?';

  @override
  String kanaExamProgress(int n, int total) {
    return 'Question $n of $total';
  }

  @override
  String kanaExamPassedText(int score, int total) {
    return 'Passed: $score of $total. You can read kana!';
  }

  @override
  String kanaExamFailedText(int score, int total, int need) {
    return '$score of $total. You need $need to pass: go over the lessons and try again.';
  }

  @override
  String get kanaExamRetry => 'Try again';

  @override
  String get kanaExamDone => 'Done';

  @override
  String get kanaExamPassedBadge => 'Passed';
}
