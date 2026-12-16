import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('hi'),
    Locale('pt'),
    Locale('zh'),
  ];

  /// No description provided for @levelBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get levelBeginner;

  /// No description provided for @levelElementary.
  ///
  /// In en, this message translates to:
  /// **'Elementary'**
  String get levelElementary;

  /// No description provided for @levelIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get levelIntermediate;

  /// No description provided for @levelPreAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Pre-advanced'**
  String get levelPreAdvanced;

  /// No description provided for @levelAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get levelAdvanced;

  /// No description provided for @shelves.
  ///
  /// In en, this message translates to:
  /// **'Shelves'**
  String get shelves;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @credits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get credits;

  /// No description provided for @slowAndSteady.
  ///
  /// In en, this message translates to:
  /// **'Slow and steady.'**
  String get slowAndSteady;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Learn. Japanese.'**
  String get tagline;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @reviewsDueNewKanji.
  ///
  /// In en, this message translates to:
  /// **'Reviews due  +  new kanji'**
  String get reviewsDueNewKanji;

  /// No description provided for @startSession.
  ///
  /// In en, this message translates to:
  /// **'Start session'**
  String get startSession;

  /// No description provided for @allDoneToday.
  ///
  /// In en, this message translates to:
  /// **'All done for today'**
  String get allDoneToday;

  /// No description provided for @allDoneNext.
  ///
  /// In en, this message translates to:
  /// **'All done  ·  next {when}'**
  String allDoneNext(String when);

  /// No description provided for @seen.
  ///
  /// In en, this message translates to:
  /// **'Seen'**
  String get seen;

  /// No description provided for @known.
  ///
  /// In en, this message translates to:
  /// **'Known'**
  String get known;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @weekMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekMon;

  /// No description provided for @weekTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekTue;

  /// No description provided for @weekWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekWed;

  /// No description provided for @weekThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekThu;

  /// No description provided for @weekFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekFri;

  /// No description provided for @weekSat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekSat;

  /// No description provided for @weekSun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekSun;

  /// No description provided for @daysInARow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Day in a row} other{Days in a row}}'**
  String daysInARow(int count);

  /// No description provided for @missedDayForgiven.
  ///
  /// In en, this message translates to:
  /// **'One missed day is forgiven.'**
  String get missedDayForgiven;

  /// No description provided for @kanjiOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Kanji of the day'**
  String get kanjiOfTheDay;

  /// No description provided for @strokeCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 stroke} other{{n} strokes}}'**
  String strokeCount(int n);

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @jlptLevel.
  ///
  /// In en, this message translates to:
  /// **'JLPT {level}'**
  String jlptLevel(String level);

  /// No description provided for @undoLastAnswer.
  ///
  /// In en, this message translates to:
  /// **'Undo last answer'**
  String get undoLastAnswer;

  /// No description provided for @gestureHint.
  ///
  /// In en, this message translates to:
  /// **'↑ skip   ↓ undo'**
  String get gestureHint;

  /// No description provided for @swipeToAnswer.
  ///
  /// In en, this message translates to:
  /// **'Drag the card'**
  String get swipeToAnswer;

  /// No description provided for @phaseNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get phaseNew;

  /// No description provided for @phaseLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get phaseLearning;

  /// No description provided for @phaseReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get phaseReview;

  /// No description provided for @phaseRelearning.
  ///
  /// In en, this message translates to:
  /// **'Relearning'**
  String get phaseRelearning;

  /// No description provided for @nothingDue.
  ///
  /// In en, this message translates to:
  /// **'Nothing due'**
  String get nothingDue;

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get sessionComplete;

  /// No description provided for @answersLabel.
  ///
  /// In en, this message translates to:
  /// **'Answers'**
  String get answersLabel;

  /// No description provided for @answeredSummary.
  ///
  /// In en, this message translates to:
  /// **'{n}{newCount, plural, =0{} other{ · {newCount} new}}'**
  String answeredSummary(int n, int newCount);

  /// No description provided for @nextLabel.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextLabel;

  /// No description provided for @nothingScheduled.
  ///
  /// In en, this message translates to:
  /// **'nothing scheduled'**
  String get nothingScheduled;

  /// No description provided for @backToShelves.
  ///
  /// In en, this message translates to:
  /// **'Back to shelves'**
  String get backToShelves;

  /// No description provided for @remainingLeft.
  ///
  /// In en, this message translates to:
  /// **'{n} left'**
  String remainingLeft(int n);

  /// No description provided for @lockedPassQuiz.
  ///
  /// In en, this message translates to:
  /// **'Pass the \"{name}\" quiz to unlock more kanji.'**
  String lockedPassQuiz(String name);

  /// No description provided for @tapToReveal.
  ///
  /// In en, this message translates to:
  /// **'Tap to reveal'**
  String get tapToReveal;

  /// No description provided for @detailsAndStrokeOrder.
  ///
  /// In en, this message translates to:
  /// **'Details and stroke order'**
  String get detailsAndStrokeOrder;

  /// No description provided for @labelOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get labelOn;

  /// No description provided for @labelKun.
  ///
  /// In en, this message translates to:
  /// **'Kun'**
  String get labelKun;

  /// No description provided for @strokesLabel.
  ///
  /// In en, this message translates to:
  /// **'Strokes'**
  String get strokesLabel;

  /// No description provided for @wordLabel.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get wordLabel;

  /// No description provided for @ratingAgain.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get ratingAgain;

  /// No description provided for @ratingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get ratingGood;

  /// No description provided for @listen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// No description provided for @flipCard.
  ///
  /// In en, this message translates to:
  /// **'Flip card'**
  String get flipCard;

  /// No description provided for @skipCard.
  ///
  /// In en, this message translates to:
  /// **'Skip card'**
  String get skipCard;

  /// No description provided for @undoAnswer.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undoAnswer;

  /// No description provided for @cardFrontLabel.
  ///
  /// In en, this message translates to:
  /// **'Card for {kanji}. Double tap to reveal the answer.'**
  String cardFrontLabel(String kanji);

  /// No description provided for @durMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n}m'**
  String durMinutes(String n);

  /// No description provided for @durHours.
  ///
  /// In en, this message translates to:
  /// **'{n}h'**
  String durHours(String n);

  /// No description provided for @durDays.
  ///
  /// In en, this message translates to:
  /// **'{n}d'**
  String durDays(String n);

  /// No description provided for @durMonths.
  ///
  /// In en, this message translates to:
  /// **'{n}mo'**
  String durMonths(String n);

  /// No description provided for @durYears.
  ///
  /// In en, this message translates to:
  /// **'{n}y'**
  String durYears(String n);

  /// No description provided for @whenNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get whenNow;

  /// No description provided for @whenInMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{in 1 minute} other{in {n} minutes}}'**
  String whenInMinutes(int n);

  /// No description provided for @whenTodayAt.
  ///
  /// In en, this message translates to:
  /// **'today at {time}'**
  String whenTodayAt(String time);

  /// No description provided for @whenTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get whenTomorrow;

  /// No description provided for @whenInDays.
  ///
  /// In en, this message translates to:
  /// **'in {n} days'**
  String whenInDays(int n);

  /// No description provided for @sectionMeanings.
  ///
  /// In en, this message translates to:
  /// **'Meanings'**
  String get sectionMeanings;

  /// No description provided for @sectionReadings.
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get sectionReadings;

  /// No description provided for @sectionCommonWords.
  ///
  /// In en, this message translates to:
  /// **'Common words'**
  String get sectionCommonWords;

  /// No description provided for @sectionExamples.
  ///
  /// In en, this message translates to:
  /// **'Examples'**
  String get sectionExamples;

  /// No description provided for @tapKanjiHint.
  ///
  /// In en, this message translates to:
  /// **'Tap any kanji for its reading and meaning.'**
  String get tapKanjiHint;

  /// No description provided for @sectionStrokeOrder.
  ///
  /// In en, this message translates to:
  /// **'Stroke order'**
  String get sectionStrokeOrder;

  /// No description provided for @infoRadical.
  ///
  /// In en, this message translates to:
  /// **'Radical'**
  String get infoRadical;

  /// No description provided for @infoCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get infoCode;

  /// No description provided for @onyomi.
  ///
  /// In en, this message translates to:
  /// **'On\'yomi'**
  String get onyomi;

  /// No description provided for @kunyomi.
  ///
  /// In en, this message translates to:
  /// **'Kun\'yomi'**
  String get kunyomi;

  /// No description provided for @noWords.
  ///
  /// In en, this message translates to:
  /// **'No words listed'**
  String get noWords;

  /// No description provided for @noExamples.
  ///
  /// In en, this message translates to:
  /// **'No examples listed'**
  String get noExamples;

  /// No description provided for @noStrokeData.
  ///
  /// In en, this message translates to:
  /// **'No stroke data for this kanji'**
  String get noStrokeData;

  /// No description provided for @tatoebaNumber.
  ///
  /// In en, this message translates to:
  /// **'Tatoeba #{id}'**
  String tatoebaNumber(String id);

  /// No description provided for @replay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get replay;

  /// No description provided for @romaji.
  ///
  /// In en, this message translates to:
  /// **'Romaji'**
  String get romaji;

  /// No description provided for @meaningLabel.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get meaningLabel;

  /// No description provided for @usualReadings.
  ///
  /// In en, this message translates to:
  /// **'Usual readings'**
  String get usualReadings;

  /// No description provided for @readAsPartOf.
  ///
  /// In en, this message translates to:
  /// **'read as part of {word}'**
  String readAsPartOf(String word);

  /// No description provided for @noDataForKanji.
  ///
  /// In en, this message translates to:
  /// **'No data for this kanji.'**
  String get noDataForKanji;

  /// No description provided for @modulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get modulesTitle;

  /// No description provided for @modulesBlurb.
  ///
  /// In en, this message translates to:
  /// **'Learn the kanji of a module, then pass its quiz to open the next one.'**
  String get modulesBlurb;

  /// No description provided for @testModeBanner.
  ///
  /// In en, this message translates to:
  /// **'Test mode · open every quiz now'**
  String get testModeBanner;

  /// No description provided for @resetQuizResults.
  ///
  /// In en, this message translates to:
  /// **'Reset quiz results'**
  String get resetQuizResults;

  /// No description provided for @studyLevelKanji.
  ///
  /// In en, this message translates to:
  /// **'Study {level} kanji'**
  String studyLevelKanji(String level);

  /// No description provided for @kanjiLearned.
  ///
  /// In en, this message translates to:
  /// **'{seen} / {total} kanji learned'**
  String kanjiLearned(int seen, int total);

  /// No description provided for @lockedPassFirst.
  ///
  /// In en, this message translates to:
  /// **'Locked · pass \"{name}\" first'**
  String lockedPassFirst(String name);

  /// No description provided for @learnMoreToUnlock.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Learn 1 more kanji to unlock the quiz} other{Learn {n} more kanji to unlock the quiz}}'**
  String learnMoreToUnlock(int n);

  /// No description provided for @quizPassed.
  ///
  /// In en, this message translates to:
  /// **'Passed {best}/6 · try another story'**
  String quizPassed(int best);

  /// No description provided for @quizBest.
  ///
  /// In en, this message translates to:
  /// **'Best {best}/6 · need {need} · try again'**
  String quizBest(int best, int need);

  /// No description provided for @quizTake.
  ///
  /// In en, this message translates to:
  /// **'Take the quiz · need {need}/6'**
  String quizTake(int need);

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz · {name}'**
  String quizTitle(String name);

  /// No description provided for @seeResult.
  ///
  /// In en, this message translates to:
  /// **'See result'**
  String get seeResult;

  /// No description provided for @questionRead.
  ///
  /// In en, this message translates to:
  /// **'How is this read?'**
  String get questionRead;

  /// No description provided for @questionWord.
  ///
  /// In en, this message translates to:
  /// **'Which word is this?'**
  String get questionWord;

  /// No description provided for @questionMeaning.
  ///
  /// In en, this message translates to:
  /// **'What does this mean?'**
  String get questionMeaning;

  /// No description provided for @modulePassed.
  ///
  /// In en, this message translates to:
  /// **'Module passed'**
  String get modulePassed;

  /// No description provided for @notYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get notYet;

  /// No description provided for @lastModuleOfLevel.
  ///
  /// In en, this message translates to:
  /// **'That was the last module of this level.'**
  String get lastModuleOfLevel;

  /// No description provided for @nextModuleOpen.
  ///
  /// In en, this message translates to:
  /// **'The next module is open.'**
  String get nextModuleOpen;

  /// No description provided for @needToPass.
  ///
  /// In en, this message translates to:
  /// **'You need {n} to pass. Read the story below, then try again with a new one.'**
  String needToPass(int n);

  /// No description provided for @theStory.
  ///
  /// In en, this message translates to:
  /// **'The story'**
  String get theStory;

  /// No description provided for @theWords.
  ///
  /// In en, this message translates to:
  /// **'The words'**
  String get theWords;

  /// No description provided for @backToModules.
  ///
  /// In en, this message translates to:
  /// **'Back to modules'**
  String get backToModules;

  /// No description provided for @tryNewStory.
  ///
  /// In en, this message translates to:
  /// **'Try a new story'**
  String get tryNewStory;

  /// No description provided for @creditsIntro.
  ///
  /// In en, this message translates to:
  /// **'Kippu stands on open data made by other people. Thank you to all of them.'**
  String get creditsIntro;

  /// No description provided for @creditsLicenceNote.
  ///
  /// In en, this message translates to:
  /// **'Content derived from CC BY-SA sources stays under the same licence. The app code is MIT.'**
  String get creditsLicenceNote;

  /// No description provided for @creditKanjiWords.
  ///
  /// In en, this message translates to:
  /// **'Kanji and words'**
  String get creditKanjiWords;

  /// No description provided for @creditKanjiWordsBody.
  ///
  /// In en, this message translates to:
  /// **'Electronic Dictionary Research and Development Group, served through kanjiapi.dev.'**
  String get creditKanjiWordsBody;

  /// No description provided for @creditStrokeOrder.
  ///
  /// In en, this message translates to:
  /// **'Stroke order'**
  String get creditStrokeOrder;

  /// No description provided for @creditStrokeBody.
  ///
  /// In en, this message translates to:
  /// **'Ulrich Apel and contributors.'**
  String get creditStrokeBody;

  /// No description provided for @creditSentences.
  ///
  /// In en, this message translates to:
  /// **'Example sentences'**
  String get creditSentences;

  /// No description provided for @creditSentencesBody.
  ///
  /// In en, this message translates to:
  /// **'Sentences and translations written by Tatoeba contributors. Each sentence shows its Tatoeba number.'**
  String get creditSentencesBody;

  /// No description provided for @creditTypeface.
  ///
  /// In en, this message translates to:
  /// **'Typeface'**
  String get creditTypeface;

  /// No description provided for @creditTypefaceBody.
  ///
  /// In en, this message translates to:
  /// **'Fontworks Inc. and contributors.'**
  String get creditTypefaceBody;

  /// No description provided for @creditMono.
  ///
  /// In en, this message translates to:
  /// **'Monospaced type'**
  String get creditMono;

  /// No description provided for @creditMonoBody.
  ///
  /// In en, this message translates to:
  /// **'IBM Corp. and contributors.'**
  String get creditMonoBody;

  /// No description provided for @creditSrs.
  ///
  /// In en, this message translates to:
  /// **'Spaced repetition'**
  String get creditSrs;

  /// No description provided for @creditSrsBody.
  ///
  /// In en, this message translates to:
  /// **'The scheduling algorithm by Jarrett Ye and the open-spaced-repetition project, reimplemented here from its published description.'**
  String get creditSrsBody;

  /// No description provided for @voiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get voiceTitle;

  /// No description provided for @voiceHint.
  ///
  /// In en, this message translates to:
  /// **'Tap one to hear it and pick it.'**
  String get voiceHint;

  /// No description provided for @noJapaneseVoices.
  ///
  /// In en, this message translates to:
  /// **'No Japanese voices found on this device.'**
  String get noJapaneseVoices;

  /// No description provided for @onlineVoice.
  ///
  /// In en, this message translates to:
  /// **'online voice'**
  String get onlineVoice;

  /// No description provided for @voiceAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get voiceAutomatic;

  /// No description provided for @loadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the kanji'**
  String get loadErrorTitle;

  /// No description provided for @loadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong reading the study data. Try again; if it keeps happening, close the app and open it again.'**
  String get loadErrorBody;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @sectionLook.
  ///
  /// In en, this message translates to:
  /// **'Look'**
  String get sectionLook;

  /// No description provided for @sectionStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get sectionStudy;

  /// No description provided for @sectionCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get sectionCard;

  /// No description provided for @sectionData.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get sectionData;

  /// No description provided for @sectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get sectionAbout;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageHint.
  ///
  /// In en, this message translates to:
  /// **'Buttons, menus, kanji meanings and the N5 modules. Example sentences and most words above N5 stay in English.'**
  String get languageHint;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themePaper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get themePaper;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeHintPaper.
  ///
  /// In en, this message translates to:
  /// **'Black ink on white paper.'**
  String get themeHintPaper;

  /// No description provided for @themeHintDark.
  ///
  /// In en, this message translates to:
  /// **'Light ink on a dark sheet, easy on the eyes at night.'**
  String get themeHintDark;

  /// No description provided for @themeHintSystem.
  ///
  /// In en, this message translates to:
  /// **'Follows your device: paper by day, dark at night.'**
  String get themeHintSystem;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @textSizeHint.
  ///
  /// In en, this message translates to:
  /// **'Makes every text in the app larger or smaller.'**
  String get textSizeHint;

  /// No description provided for @sizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sizeSmall;

  /// No description provided for @sizeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get sizeNormal;

  /// No description provided for @sizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get sizeLarge;

  /// No description provided for @sizeHuge.
  ///
  /// In en, this message translates to:
  /// **'Huge'**
  String get sizeHuge;

  /// No description provided for @newPerDay.
  ///
  /// In en, this message translates to:
  /// **'New kanji per day'**
  String get newPerDay;

  /// No description provided for @newPerDayHint.
  ///
  /// In en, this message translates to:
  /// **'How many kanji you start each day.'**
  String get newPerDayHint;

  /// No description provided for @reviewsPerDay.
  ///
  /// In en, this message translates to:
  /// **'Reviews per day'**
  String get reviewsPerDay;

  /// No description provided for @reviewsPerDayHint.
  ///
  /// In en, this message translates to:
  /// **'What is left waits for tomorrow. Fewer new kanji come while the day is full.'**
  String get reviewsPerDayHint;

  /// No description provided for @limitAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get limitAll;

  /// No description provided for @cardOrder.
  ///
  /// In en, this message translates to:
  /// **'Card order'**
  String get cardOrder;

  /// No description provided for @cardOrderHint.
  ///
  /// In en, this message translates to:
  /// **'What a session starts with.'**
  String get cardOrderHint;

  /// No description provided for @orderDueFirst.
  ///
  /// In en, this message translates to:
  /// **'Reviews first'**
  String get orderDueFirst;

  /// No description provided for @orderNewFirst.
  ///
  /// In en, this message translates to:
  /// **'New first'**
  String get orderNewFirst;

  /// No description provided for @orderMixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get orderMixed;

  /// No description provided for @targetMemory.
  ///
  /// In en, this message translates to:
  /// **'Target memory'**
  String get targetMemory;

  /// No description provided for @targetMemoryHigh.
  ///
  /// In en, this message translates to:
  /// **'Remember almost everything, with many more reviews.'**
  String get targetMemoryHigh;

  /// No description provided for @targetMemoryMid.
  ///
  /// In en, this message translates to:
  /// **'Balanced: the recommended setting.'**
  String get targetMemoryMid;

  /// No description provided for @targetMemoryLow.
  ///
  /// In en, this message translates to:
  /// **'Fewer reviews; you will forget a bit more.'**
  String get targetMemoryLow;

  /// No description provided for @missedReturns.
  ///
  /// In en, this message translates to:
  /// **'Missed card returns in'**
  String get missedReturns;

  /// No description provided for @missedReturnsHint.
  ///
  /// In en, this message translates to:
  /// **'Minutes before a card you got wrong comes back.'**
  String get missedReturnsHint;

  /// No description provided for @autoPlay.
  ///
  /// In en, this message translates to:
  /// **'Read aloud on reveal'**
  String get autoPlay;

  /// No description provided for @autoPlayHint.
  ///
  /// In en, this message translates to:
  /// **'Plays the reading when you turn the card over.'**
  String get autoPlayHint;

  /// No description provided for @showIntervals.
  ///
  /// In en, this message translates to:
  /// **'Show next review time'**
  String get showIntervals;

  /// No description provided for @showIntervalsHint.
  ///
  /// In en, this message translates to:
  /// **'The 10m / 4d under each answer.'**
  String get showIntervalsHint;

  /// No description provided for @gestureHints.
  ///
  /// In en, this message translates to:
  /// **'Gesture hints'**
  String get gestureHints;

  /// No description provided for @gestureHintsHint.
  ///
  /// In en, this message translates to:
  /// **'The skip / undo / flip reminder under the card.'**
  String get gestureHintsHint;

  /// No description provided for @vibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @vibrationHint.
  ///
  /// In en, this message translates to:
  /// **'A small buzz on taps and swipes.'**
  String get vibrationHint;

  /// No description provided for @reduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get reduceMotion;

  /// No description provided for @reduceMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Turns the card over instantly.'**
  String get reduceMotionHint;

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @erase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get erase;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @copyBackup.
  ///
  /// In en, this message translates to:
  /// **'Copy backup'**
  String get copyBackup;

  /// No description provided for @copyBackupHint.
  ///
  /// In en, this message translates to:
  /// **'Puts all your progress on the clipboard as text.'**
  String get copyBackupHint;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get restoreBackup;

  /// No description provided for @restoreBackupHint.
  ///
  /// In en, this message translates to:
  /// **'Replaces your progress with a copied backup.'**
  String get restoreBackupHint;

  /// No description provided for @resetSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset settings'**
  String get resetSettings;

  /// No description provided for @resetSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Back to the defaults. Progress is kept.'**
  String get resetSettingsHint;

  /// No description provided for @eraseProgress.
  ///
  /// In en, this message translates to:
  /// **'Erase all progress'**
  String get eraseProgress;

  /// No description provided for @eraseProgressHint.
  ///
  /// In en, this message translates to:
  /// **'Deletes every card, the streak and quiz results.'**
  String get eraseProgressHint;

  /// No description provided for @backupCopied.
  ///
  /// In en, this message translates to:
  /// **'Backup copied. Paste it somewhere safe.'**
  String get backupCopied;

  /// No description provided for @noBackupOnClipboard.
  ///
  /// In en, this message translates to:
  /// **'The clipboard has no Kippu backup.'**
  String get noBackupOnClipboard;

  /// No description provided for @restoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get restoreTitle;

  /// No description provided for @restoreBody.
  ///
  /// In en, this message translates to:
  /// **'Your current progress will be replaced.'**
  String get restoreBody;

  /// No description provided for @restoredCards.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Restored 1 card.} other{Restored {n} cards.}}'**
  String restoredCards(int n);

  /// No description provided for @resetSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset settings?'**
  String get resetSettingsTitle;

  /// No description provided for @resetSettingsBody.
  ///
  /// In en, this message translates to:
  /// **'Every option goes back to its default.'**
  String get resetSettingsBody;

  /// No description provided for @settingsWereReset.
  ///
  /// In en, this message translates to:
  /// **'Settings reset.'**
  String get settingsWereReset;

  /// No description provided for @eraseTitle.
  ///
  /// In en, this message translates to:
  /// **'Erase all progress?'**
  String get eraseTitle;

  /// No description provided for @eraseBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Copy a backup first if you might want it back.'**
  String get eraseBody;

  /// No description provided for @progressErased.
  ///
  /// In en, this message translates to:
  /// **'Progress erased.'**
  String get progressErased;

  /// No description provided for @designAssets.
  ///
  /// In en, this message translates to:
  /// **'Design assets'**
  String get designAssets;

  /// No description provided for @designAssetsHint.
  ///
  /// In en, this message translates to:
  /// **'Logo, colours and card pieces for artwork.'**
  String get designAssetsHint;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @kanaDojo.
  ///
  /// In en, this message translates to:
  /// **'Kana dojo'**
  String get kanaDojo;

  /// No description provided for @kanaOptional.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get kanaOptional;

  /// No description provided for @kanaMastered.
  ///
  /// In en, this message translates to:
  /// **'{seen}/{total} known'**
  String kanaMastered(int seen, int total);

  /// No description provided for @hiragana.
  ///
  /// In en, this message translates to:
  /// **'Hiragana'**
  String get hiragana;

  /// No description provided for @katakana.
  ///
  /// In en, this message translates to:
  /// **'Katakana'**
  String get katakana;

  /// No description provided for @kanaDakuten.
  ///
  /// In en, this message translates to:
  /// **'Include dakuten (が ぱ)'**
  String get kanaDakuten;

  /// No description provided for @timeAttack.
  ///
  /// In en, this message translates to:
  /// **'Time attack'**
  String get timeAttack;

  /// No description provided for @timeAttackBlurb.
  ///
  /// In en, this message translates to:
  /// **'Every kana, as fast as you can. A mistake costs 5 seconds.'**
  String get timeAttackBlurb;

  /// No description provided for @kanaChartHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a kana to hear it. ▶ practises a row.'**
  String get kanaChartHint;

  /// No description provided for @kanaPracticeRow.
  ///
  /// In en, this message translates to:
  /// **'Practise row'**
  String get kanaPracticeRow;

  /// No description provided for @kanaStudyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the circle to hear it.'**
  String get kanaStudyHint;

  /// No description provided for @kanaStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get kanaStart;

  /// No description provided for @kanaTap.
  ///
  /// In en, this message translates to:
  /// **'Tap'**
  String get kanaTap;

  /// No description provided for @kanaType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get kanaType;

  /// No description provided for @kanaTypeHint.
  ///
  /// In en, this message translates to:
  /// **'type the reading'**
  String get kanaTypeHint;

  /// No description provided for @kanaPickOne.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one.'**
  String get kanaPickOne;

  /// No description provided for @kanaNoBest.
  ///
  /// In en, this message translates to:
  /// **'No record yet.'**
  String get kanaNoBest;

  /// No description provided for @kanaBest.
  ///
  /// In en, this message translates to:
  /// **'Best: {time}'**
  String kanaBest(String time);

  /// No description provided for @kanaLeft.
  ///
  /// In en, this message translates to:
  /// **'{n} left'**
  String kanaLeft(int n);

  /// No description provided for @kanaPenalty.
  ///
  /// In en, this message translates to:
  /// **'+5s'**
  String get kanaPenalty;

  /// No description provided for @kanaNewRecord.
  ///
  /// In en, this message translates to:
  /// **'New record'**
  String get kanaNewRecord;

  /// No description provided for @kanaMistakes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No mistakes} =1{1 mistake} other{{n} mistakes}}'**
  String kanaMistakes(int n);

  /// No description provided for @kanaPlayAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get kanaPlayAgain;

  /// No description provided for @kanaBackToDojo.
  ///
  /// In en, this message translates to:
  /// **'Back to dojo'**
  String get kanaBackToDojo;

  /// No description provided for @kanaLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get kanaLearn;

  /// No description provided for @kanaLearnBlurb.
  ///
  /// In en, this message translates to:
  /// **'One line at a time: see it, hear it, then practise.'**
  String get kanaLearnBlurb;

  /// No description provided for @kanaPracticeMix.
  ///
  /// In en, this message translates to:
  /// **'Includes a few kana from earlier lines that still need work.'**
  String get kanaPracticeMix;

  /// No description provided for @kanaLineKnown.
  ///
  /// In en, this message translates to:
  /// **'You know this line. Come back to it tomorrow to keep it fresh.'**
  String get kanaLineKnown;

  /// No description provided for @kanaLineNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not firm yet. One more round with no mistakes and it is yours.'**
  String get kanaLineNotYet;

  /// No description provided for @kanaMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get kanaMore;

  /// No description provided for @kanaLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get kanaLess;

  /// No description provided for @kanaKnownOf.
  ///
  /// In en, this message translates to:
  /// **'{known} of {total} known'**
  String kanaKnownOf(int known, int total);

  /// No description provided for @kanaLearnHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a line to open it. Everything is on this page.'**
  String get kanaLearnHint;

  /// No description provided for @kanaShowTable.
  ///
  /// In en, this message translates to:
  /// **'Show the kana table'**
  String get kanaShowTable;

  /// No description provided for @kanaHideTable.
  ///
  /// In en, this message translates to:
  /// **'Hide the table'**
  String get kanaHideTable;

  /// No description provided for @kanaNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get kanaNext;

  /// No description provided for @kanaPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get kanaPrevious;

  /// No description provided for @kanaPractise.
  ///
  /// In en, this message translates to:
  /// **'Practise'**
  String get kanaPractise;

  /// No description provided for @kanaNextRow.
  ///
  /// In en, this message translates to:
  /// **'Next line'**
  String get kanaNextRow;

  /// No description provided for @onDefinition.
  ///
  /// In en, this message translates to:
  /// **'The reading that came from Chinese. Mostly used when kanji are joined into one word. Written here in katakana.'**
  String get onDefinition;

  /// No description provided for @kunDefinition.
  ///
  /// In en, this message translates to:
  /// **'The native Japanese reading. Mostly used when the kanji stands alone or is followed by hiragana. Written here in hiragana.'**
  String get kunDefinition;

  /// No description provided for @notebook.
  ///
  /// In en, this message translates to:
  /// **'Notebook'**
  String get notebook;

  /// No description provided for @saveWord.
  ///
  /// In en, this message translates to:
  /// **'Save to notebook'**
  String get saveWord;

  /// No description provided for @savedRemove.
  ///
  /// In en, this message translates to:
  /// **'Saved — remove'**
  String get savedRemove;

  /// No description provided for @removeWord.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeWord;

  /// No description provided for @notebookEmpty.
  ///
  /// In en, this message translates to:
  /// **'No words yet. Tap a word in a story, or the bookmark next to a word, to keep it here.'**
  String get notebookEmpty;

  /// No description provided for @newKanji.
  ///
  /// In en, this message translates to:
  /// **'New kanji'**
  String get newKanji;

  /// No description provided for @tapWordsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap any word to see what it means.'**
  String get tapWordsHint;

  /// No description provided for @undoRestore.
  ///
  /// In en, this message translates to:
  /// **'Undo last restore'**
  String get undoRestore;

  /// No description provided for @undoRestoreHint.
  ///
  /// In en, this message translates to:
  /// **'Brings back the progress you had before restoring.'**
  String get undoRestoreHint;

  /// No description provided for @undoRestoreBody.
  ///
  /// In en, this message translates to:
  /// **'Anything studied since the restore will be lost.'**
  String get undoRestoreBody;

  /// No description provided for @undoRestoreDone.
  ///
  /// In en, this message translates to:
  /// **'Your earlier progress is back.'**
  String get undoRestoreDone;

  /// No description provided for @takeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Take the quiz: {name}'**
  String takeQuiz(String name);

  /// No description provided for @finishN5First.
  ///
  /// In en, this message translates to:
  /// **'Finish N5 or take the exam'**
  String get finishN5First;

  /// No description provided for @levelLockedNote.
  ///
  /// In en, this message translates to:
  /// **'Pass every N5 quiz to open new {level} kanji.'**
  String levelLockedNote(String level);

  /// No description provided for @newLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You have already started today\'s new kanji.'**
  String get newLimitReached;

  /// No description provided for @kanaFont.
  ///
  /// In en, this message translates to:
  /// **'Kana typeface'**
  String get kanaFont;

  /// No description provided for @kanaFontHint.
  ///
  /// In en, this message translates to:
  /// **'The shapes of hiragana and katakana.'**
  String get kanaFontHint;

  /// No description provided for @kanaFontDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get kanaFontDigital;

  /// No description provided for @kanaFontBrush.
  ///
  /// In en, this message translates to:
  /// **'Brush'**
  String get kanaFontBrush;

  /// No description provided for @creditKana.
  ///
  /// In en, this message translates to:
  /// **'Kana typeface'**
  String get creditKana;

  /// No description provided for @creditKanaBody.
  ///
  /// In en, this message translates to:
  /// **'Used for hiragana and katakana, by the M+ FONTS project.'**
  String get creditKanaBody;

  /// No description provided for @alreadyKnow.
  ///
  /// In en, this message translates to:
  /// **'I already know this one'**
  String get alreadyKnow;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn {n} more'**
  String learnMore(int n);

  /// No description provided for @heavyDayNote.
  ///
  /// In en, this message translates to:
  /// **'That is a lot of new kanji for one day: the reviews will pile up.'**
  String get heavyDayNote;

  /// No description provided for @examEntry.
  ///
  /// In en, this message translates to:
  /// **'I already know {level}: take the exam'**
  String examEntry(String level);

  /// No description provided for @examTitle.
  ///
  /// In en, this message translates to:
  /// **'{level} level exam'**
  String examTitle(String level);

  /// No description provided for @examIntro.
  ///
  /// In en, this message translates to:
  /// **'35 questions, about 15 to 20 minutes. To pass you need 80% overall and at least half of each part. You cannot go back to a question.'**
  String get examIntro;

  /// No description provided for @examStart.
  ///
  /// In en, this message translates to:
  /// **'Start the exam'**
  String get examStart;

  /// No description provided for @examSecReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get examSecReading;

  /// No description provided for @examSecWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get examSecWriting;

  /// No description provided for @examSecContext.
  ///
  /// In en, this message translates to:
  /// **'Words in context'**
  String get examSecContext;

  /// No description provided for @examSecPassage.
  ///
  /// In en, this message translates to:
  /// **'Short texts'**
  String get examSecPassage;

  /// No description provided for @examAskReading.
  ///
  /// In en, this message translates to:
  /// **'How is the underlined word read?'**
  String get examAskReading;

  /// No description provided for @examAskWriting.
  ///
  /// In en, this message translates to:
  /// **'How is the underlined word written?'**
  String get examAskWriting;

  /// No description provided for @examAskContext.
  ///
  /// In en, this message translates to:
  /// **'Which word completes the sentence?'**
  String get examAskContext;

  /// No description provided for @examAskPassage.
  ///
  /// In en, this message translates to:
  /// **'Read and answer.'**
  String get examAskPassage;

  /// No description provided for @examNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get examNext;

  /// No description provided for @examFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get examFinish;

  /// No description provided for @examPassed.
  ///
  /// In en, this message translates to:
  /// **'You passed!'**
  String get examPassed;

  /// No description provided for @examPassedBody.
  ///
  /// In en, this message translates to:
  /// **'The next level is open. The kanji up to {level} count as known and will come back for review little by little; the ones you missed will be taught.'**
  String examPassedBody(String level);

  /// No description provided for @examFailed.
  ///
  /// In en, this message translates to:
  /// **'Not this time'**
  String get examFailed;

  /// No description provided for @examRetry.
  ///
  /// In en, this message translates to:
  /// **'You can try again {when}.'**
  String examRetry(String when);

  /// No description provided for @examWeak.
  ///
  /// In en, this message translates to:
  /// **'Modules to work on'**
  String get examWeak;

  /// No description provided for @examLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave the exam?'**
  String get examLeaveTitle;

  /// No description provided for @examLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers will be lost.'**
  String get examLeaveBody;

  /// No description provided for @examLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get examLeave;

  /// No description provided for @examCooldown.
  ///
  /// In en, this message translates to:
  /// **'Level exam available again {when}.'**
  String examCooldown(String when);

  /// No description provided for @skipTitle.
  ///
  /// In en, this message translates to:
  /// **'Skip to {level}'**
  String skipTitle(String level);

  /// No description provided for @skipBody.
  ///
  /// In en, this message translates to:
  /// **'Already know everything up to {level}? Take its exam. If you pass, those kanji count as known and the next level is yours.'**
  String skipBody(String level);

  /// No description provided for @skipExam.
  ///
  /// In en, this message translates to:
  /// **'Take the {level} exam'**
  String skipExam(String level);

  /// No description provided for @examWeakKanji.
  ///
  /// In en, this message translates to:
  /// **'Kanji to review'**
  String get examWeakKanji;

  /// No description provided for @certificate.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get certificate;

  /// No description provided for @certName.
  ///
  /// In en, this message translates to:
  /// **'Your name (optional)'**
  String get certName;

  /// No description provided for @certThisIs.
  ///
  /// In en, this message translates to:
  /// **'This certificate belongs to'**
  String get certThisIs;

  /// No description provided for @certFor.
  ///
  /// In en, this message translates to:
  /// **'for passing the level exam'**
  String get certFor;

  /// No description provided for @certScore.
  ///
  /// In en, this message translates to:
  /// **'{score} of {total} correct'**
  String certScore(int score, int total);

  /// No description provided for @certDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'A certificate of the Kippu app. It is not the official JLPT.'**
  String get certDisclaimer;

  /// No description provided for @certShareText.
  ///
  /// In en, this message translates to:
  /// **'I passed the {level} exam on Kippu!'**
  String certShareText(String level);

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @shareAchievement.
  ///
  /// In en, this message translates to:
  /// **'Share achievement'**
  String get shareAchievement;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'This device could not share the image.'**
  String get shareFailed;

  /// No description provided for @sectionAchievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get sectionAchievements;

  /// No description provided for @certOfLevel.
  ///
  /// In en, this message translates to:
  /// **'{level} certificate'**
  String certOfLevel(String level);

  /// No description provided for @widgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Kanji of the day widget'**
  String get widgetTitle;

  /// No description provided for @widgetHint.
  ///
  /// In en, this message translates to:
  /// **'Puts today’s kanji on your home screen.'**
  String get widgetHint;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @widgetManual.
  ///
  /// In en, this message translates to:
  /// **'Add it from your home screen: hold an empty spot and choose Widgets.'**
  String get widgetManual;

  /// No description provided for @celebrations.
  ///
  /// In en, this message translates to:
  /// **'Celebrations'**
  String get celebrations;

  /// No description provided for @celebrationsHint.
  ///
  /// In en, this message translates to:
  /// **'An animation when you reach a milestone.'**
  String get celebrationsHint;

  /// No description provided for @celebrateContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get celebrateContinue;

  /// No description provided for @celReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Today’s ticket, punched!'**
  String get celReviewTitle;

  /// No description provided for @celReviewDetail.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 answer in this session.} other{{count} answers in this session.}}'**
  String celReviewDetail(int count);

  /// No description provided for @celQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Module passed!'**
  String get celQuizTitle;

  /// No description provided for @celQuizDetail.
  ///
  /// In en, this message translates to:
  /// **'You read the whole story of “{module}”.'**
  String celQuizDetail(String module);

  /// No description provided for @celExamTitle.
  ///
  /// In en, this message translates to:
  /// **'You passed {level}!'**
  String celExamTitle(String level);

  /// No description provided for @celExamDetail.
  ///
  /// In en, this message translates to:
  /// **'Next stop: the level above. Your certificate is ready.'**
  String get celExamDetail;

  /// No description provided for @celKanaTitle.
  ///
  /// In en, this message translates to:
  /// **'Challenge complete!'**
  String get celKanaTitle;

  /// No description provided for @celKanaDetail.
  ///
  /// In en, this message translates to:
  /// **'Your time: {time}.'**
  String celKanaDetail(String time);

  /// No description provided for @celRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'New record!'**
  String get celRecordTitle;

  /// No description provided for @celRecordDetail.
  ///
  /// In en, this message translates to:
  /// **'Your best time: {time}.'**
  String celRecordDetail(String time);

  /// No description provided for @celStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} days in a row!'**
  String celStreakTitle(int count);

  /// No description provided for @celStreakDetail.
  ///
  /// In en, this message translates to:
  /// **'Slow and steady gets there.'**
  String get celStreakDetail;

  /// No description provided for @practiceReview.
  ///
  /// In en, this message translates to:
  /// **'Review these kanji'**
  String get practiceReview;

  /// No description provided for @practiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get practiceTitle;

  /// No description provided for @practiceNote.
  ///
  /// In en, this message translates to:
  /// **'Review only: your schedule does not change.'**
  String get practiceNote;

  /// No description provided for @practiceGroup.
  ///
  /// In en, this message translates to:
  /// **'Group {number}'**
  String practiceGroup(int number);

  /// No description provided for @practiceDone.
  ///
  /// In en, this message translates to:
  /// **'Practice done'**
  String get practiceDone;

  /// No description provided for @practiceSummary.
  ///
  /// In en, this message translates to:
  /// **'{total} kanji practised, {missed} to watch.'**
  String practiceSummary(int total, int missed);

  /// No description provided for @practiceMissed.
  ///
  /// In en, this message translates to:
  /// **'Only the ones I missed ({count})'**
  String practiceMissed(int count);

  /// No description provided for @practiceAgain.
  ///
  /// In en, this message translates to:
  /// **'Practise again'**
  String get practiceAgain;

  /// No description provided for @practiceBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get practiceBack;

  /// No description provided for @levelHint.
  ///
  /// In en, this message translates to:
  /// **'Untick what you do not want to study now. Your progress is kept.'**
  String get levelHint;

  /// No description provided for @levelDue.
  ///
  /// In en, this message translates to:
  /// **'{reviews} to review · {fresh} new'**
  String levelDue(int reviews, int fresh);

  /// No description provided for @levelReview.
  ///
  /// In en, this message translates to:
  /// **'Nothing due: review {count} ticked'**
  String levelReview(int count);

  /// No description provided for @quizKnow.
  ///
  /// In en, this message translates to:
  /// **'I know this module: take the quiz'**
  String get quizKnow;

  /// No description provided for @breakTitle.
  ///
  /// In en, this message translates to:
  /// **'Reviews done'**
  String get breakTitle;

  /// No description provided for @breakNext.
  ///
  /// In en, this message translates to:
  /// **'Now for today\'s new kanji: {count}'**
  String breakNext(int count);

  /// No description provided for @breakRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get breakRight;

  /// No description provided for @breakWrong.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get breakWrong;

  /// No description provided for @breakGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get breakGo;

  /// No description provided for @reviewsLabel.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviewsLabel;

  /// No description provided for @rightWrong.
  ///
  /// In en, this message translates to:
  /// **'{right} right · {wrong} missed'**
  String rightWrong(int right, int wrong);

  /// No description provided for @tutSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get tutSkip;

  /// No description provided for @tutNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tutNext;

  /// No description provided for @tutStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get tutStart;

  /// No description provided for @tutWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'So glad you are here'**
  String get tutWelcomeTitle;

  /// No description provided for @tutWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Learning Japanese is a journey, and Kippu is your ticket: きっぷ (kippu) means just that. No rush, and nothing to know beforehand.'**
  String get tutWelcomeBody;

  /// No description provided for @tutCardTitle.
  ///
  /// In en, this message translates to:
  /// **'The card'**
  String get tutCardTitle;

  /// No description provided for @tutCardFlip.
  ///
  /// In en, this message translates to:
  /// **'Look at the kanji, try to remember it, then tap to see the answer.'**
  String get tutCardFlip;

  /// No description provided for @tutCardThrow.
  ///
  /// In en, this message translates to:
  /// **'Drag right if you remembered, left if you did not.'**
  String get tutCardThrow;

  /// No description provided for @tutCardMore.
  ///
  /// In en, this message translates to:
  /// **'Swipe up to skip a card and down to undo your last answer.'**
  String get tutCardMore;

  /// No description provided for @tutRepeatTitle.
  ///
  /// In en, this message translates to:
  /// **'Why it comes back'**
  String get tutRepeatTitle;

  /// No description provided for @tutRepeatBody.
  ///
  /// In en, this message translates to:
  /// **'A new kanji returns the same day, then 1, 3 and 7 days later. After that the gaps grow: weeks, then months.'**
  String get tutRepeatBody;

  /// No description provided for @tutRepeatMiss.
  ///
  /// In en, this message translates to:
  /// **'Missed it? No problem: it comes back in a few minutes and starts over.'**
  String get tutRepeatMiss;

  /// No description provided for @tutUseTitle.
  ///
  /// In en, this message translates to:
  /// **'How to use it well'**
  String get tutUseTitle;

  /// No description provided for @tutUseDaily.
  ///
  /// In en, this message translates to:
  /// **'Once a day, do the whole session: reviews first, then the new kanji. If reviews fill the day, fewer new ones come.'**
  String get tutUseDaily;

  /// No description provided for @tutUseHonest.
  ///
  /// In en, this message translates to:
  /// **'Be honest. If you hesitated and it did not come, drag left: that is what makes the schedule work.'**
  String get tutUseHonest;

  /// No description provided for @tutUseForgiven.
  ///
  /// In en, this message translates to:
  /// **'Missed a day? Your streak forgives one.'**
  String get tutUseForgiven;

  /// No description provided for @tutToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tutToday;

  /// No description provided for @tutNew.
  ///
  /// In en, this message translates to:
  /// **'new a day'**
  String get tutNew;

  /// No description provided for @tutReviews.
  ///
  /// In en, this message translates to:
  /// **'reviews at most'**
  String get tutReviews;

  /// No description provided for @tutMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'There is more'**
  String get tutMoreTitle;

  /// No description provided for @tutMoreModules.
  ///
  /// In en, this message translates to:
  /// **'Open N5 to see the modules, choose what to study and take their quizzes. Already know it? Take the exam and move on.'**
  String get tutMoreModules;

  /// No description provided for @tutMoreKana.
  ///
  /// In en, this message translates to:
  /// **'The kana dojo teaches hiragana and katakana. If you cannot read them yet, start there.'**
  String get tutMoreKana;

  /// No description provided for @tutMoreSettings.
  ///
  /// In en, this message translates to:
  /// **'In settings you change how many kanji a day, the look and the sound.'**
  String get tutMoreSettings;

  /// No description provided for @tutReplay.
  ///
  /// In en, this message translates to:
  /// **'Tutorial'**
  String get tutReplay;

  /// No description provided for @tutReplayHint.
  ///
  /// In en, this message translates to:
  /// **'How the app works, once more.'**
  String get tutReplayHint;

  /// No description provided for @kanaHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Hiragana or katakana?'**
  String get kanaHelpTitle;

  /// No description provided for @kanaHelpSame.
  ///
  /// In en, this message translates to:
  /// **'They are two ways of writing the same sounds: あ and ア are both \"a\". Neither carries a meaning of its own, unlike kanji.'**
  String get kanaHelpSame;

  /// No description provided for @kanaHelpHira.
  ///
  /// In en, this message translates to:
  /// **'Rounded shapes. For Japanese words and the grammar that ties a sentence together.'**
  String get kanaHelpHira;

  /// No description provided for @kanaHelpKata.
  ///
  /// In en, this message translates to:
  /// **'Angular shapes. For words from other languages, foreign names, sounds and emphasis.'**
  String get kanaHelpKata;

  /// No description provided for @kanaHelpStart.
  ///
  /// In en, this message translates to:
  /// **'Start with hiragana: you will see it everywhere.'**
  String get kanaHelpStart;

  /// No description provided for @guideTitle.
  ///
  /// In en, this message translates to:
  /// **'Japanese guide'**
  String get guideTitle;

  /// No description provided for @guideStart.
  ///
  /// In en, this message translates to:
  /// **'First steps'**
  String get guideStart;

  /// No description provided for @guideWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get guideWriting;

  /// No description provided for @guideGrammar.
  ///
  /// In en, this message translates to:
  /// **'Basic grammar'**
  String get guideGrammar;

  /// No description provided for @guideAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Going further'**
  String get guideAdvanced;

  /// No description provided for @askKanaTitle.
  ///
  /// In en, this message translates to:
  /// **'Can you read hiragana and katakana?'**
  String get askKanaTitle;

  /// No description provided for @askKanaBody.
  ///
  /// In en, this message translates to:
  /// **'They are the two Japanese alphabets. Everything else builds on them.'**
  String get askKanaBody;

  /// No description provided for @askKanaNo.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get askKanaNo;

  /// No description provided for @askKanaNoHint.
  ///
  /// In en, this message translates to:
  /// **'Start with hiragana, with romaji to help you.'**
  String get askKanaNoHint;

  /// No description provided for @askKanaYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, I can'**
  String get askKanaYes;

  /// No description provided for @askKanaYesHint.
  ///
  /// In en, this message translates to:
  /// **'Go straight to the kanji.'**
  String get askKanaYesHint;

  /// No description provided for @pathStamp.
  ///
  /// In en, this message translates to:
  /// **'First step'**
  String get pathStamp;

  /// No description provided for @pathTitle.
  ///
  /// In en, this message translates to:
  /// **'Start with hiragana'**
  String get pathTitle;

  /// No description provided for @pathProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} learned'**
  String pathProgress(int done, int total);

  /// No description provided for @pathContinue.
  ///
  /// In en, this message translates to:
  /// **'Hiragana lessons'**
  String get pathContinue;

  /// No description provided for @pathSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip to the kanji'**
  String get pathSkip;

  /// No description provided for @pathAsk.
  ///
  /// In en, this message translates to:
  /// **'Kanji before hiragana?'**
  String get pathAsk;

  /// No description provided for @pathAskBody.
  ///
  /// In en, this message translates to:
  /// **'Readings are written in kana, so finishing hiragana first makes kanji much easier. You can still go now: romaji will help.'**
  String get pathAskBody;

  /// No description provided for @romajiSetting.
  ///
  /// In en, this message translates to:
  /// **'Romaji'**
  String get romajiSetting;

  /// No description provided for @romajiSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Latin letters under the readings. Turn it off once you read kana well.'**
  String get romajiSettingHint;

  /// No description provided for @tutMoreGuide.
  ///
  /// In en, this message translates to:
  /// **'The (!) button explains Japanese, from the basics on, whenever you want.'**
  String get tutMoreGuide;

  /// No description provided for @guideHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get guideHistory;

  /// No description provided for @guideSounds.
  ///
  /// In en, this message translates to:
  /// **'Pronunciation'**
  String get guideSounds;

  /// No description provided for @guideForeign.
  ///
  /// In en, this message translates to:
  /// **'Foreign words'**
  String get guideForeign;

  /// No description provided for @guideCuriosities.
  ///
  /// In en, this message translates to:
  /// **'Curiosities'**
  String get guideCuriosities;

  /// No description provided for @guideNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {section}'**
  String guideNext(String section);

  /// No description provided for @introChapterWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get introChapterWelcome;

  /// No description provided for @introChapterYou.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get introChapterYou;

  /// No description provided for @introChapterHow.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get introChapterHow;

  /// No description provided for @introChapterGo.
  ///
  /// In en, this message translates to:
  /// **'All set'**
  String get introChapterGo;

  /// No description provided for @introRouteTitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey'**
  String get introRouteTitle;

  /// No description provided for @introRouteBody.
  ///
  /// In en, this message translates to:
  /// **'Three stops, one at a time. A few minutes a day are enough.'**
  String get introRouteBody;

  /// No description provided for @introStopSounds.
  ///
  /// In en, this message translates to:
  /// **'The sounds'**
  String get introStopSounds;

  /// No description provided for @introStopSoundsHint.
  ///
  /// In en, this message translates to:
  /// **'Hiragana and katakana, the two sound alphabets.'**
  String get introStopSoundsHint;

  /// No description provided for @introStopKanji.
  ///
  /// In en, this message translates to:
  /// **'The kanji'**
  String get introStopKanji;

  /// No description provided for @introStopKanjiHint.
  ///
  /// In en, this message translates to:
  /// **'From N5 on, a few new a day, reviewed at the right time.'**
  String get introStopKanjiHint;

  /// No description provided for @introStopLanguage.
  ///
  /// In en, this message translates to:
  /// **'The language'**
  String get introStopLanguage;

  /// No description provided for @introStopLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Pronunciation, history, grammar and curiosities, under the (!) button.'**
  String get introStopLanguageHint;

  /// No description provided for @introBonVoyage.
  ///
  /// In en, this message translates to:
  /// **'have a good trip'**
  String get introBonVoyage;

  /// No description provided for @kanaLessonIntro.
  ///
  /// In en, this message translates to:
  /// **'Japanese has 46 basic sounds, and each kana is one of them. Each lesson is one line of the table: see the kana, hear it, then practise. One or two lines a day is plenty. Say every sound out loud, and the next day start with a quick review.'**
  String get kanaLessonIntro;

  /// No description provided for @kanaTipShi.
  ///
  /// In en, this message translates to:
  /// **'Read \"shi\", like the start of \"sheep\".'**
  String get kanaTipShi;

  /// No description provided for @kanaTipChi.
  ///
  /// In en, this message translates to:
  /// **'Read \"chi\", like the start of \"cheese\".'**
  String get kanaTipChi;

  /// No description provided for @kanaTipTsu.
  ///
  /// In en, this message translates to:
  /// **'Read \"tsu\": the \"ts\" of \"cats\" and a short \"u\".'**
  String get kanaTipTsu;

  /// No description provided for @kanaTipFu.
  ///
  /// In en, this message translates to:
  /// **'Read \"fu\", but soft: blow between the lips, without touching the teeth.'**
  String get kanaTipFu;

  /// No description provided for @kanaTipHa.
  ///
  /// In en, this message translates to:
  /// **'Read \"ha\". As the particle that marks the topic it is read \"wa\": watashi wa.'**
  String get kanaTipHa;

  /// No description provided for @kanaTipHe.
  ///
  /// In en, this message translates to:
  /// **'Read \"he\". As the particle for direction it is read \"e\".'**
  String get kanaTipHe;

  /// No description provided for @kanaTipWo.
  ///
  /// In en, this message translates to:
  /// **'Read \"o\", the same as お. It is used almost only as the particle that marks the object: hon o yomu.'**
  String get kanaTipWo;

  /// No description provided for @kanaTipN.
  ///
  /// In en, this message translates to:
  /// **'The only kana that is neither a vowel nor a consonant plus a vowel. It is a nasal sound, like \"n\" or \"m\", and takes a whole beat.'**
  String get kanaTipN;

  /// No description provided for @kanaTipJi.
  ///
  /// In en, this message translates to:
  /// **'じ and ぢ are both read \"ji\". You will almost always meet じ.'**
  String get kanaTipJi;

  /// No description provided for @kanaTipZu.
  ///
  /// In en, this message translates to:
  /// **'ず and づ are both read \"zu\". You will almost always meet ず.'**
  String get kanaTipZu;

  /// No description provided for @kanaMarkDakuten.
  ///
  /// In en, this message translates to:
  /// **'The two strokes ゛ (ten-ten) make the sound buzz in the throat.'**
  String get kanaMarkDakuten;

  /// No description provided for @kanaMarkHandakuten.
  ///
  /// In en, this message translates to:
  /// **'The small circle ゜ (maru) turns the h sound into p.'**
  String get kanaMarkHandakuten;

  /// No description provided for @kanaSameAs.
  ///
  /// In en, this message translates to:
  /// **'Same sound as {kana}'**
  String kanaSameAs(String kana);

  /// No description provided for @guideStudy.
  ///
  /// In en, this message translates to:
  /// **'How to study'**
  String get guideStudy;

  /// No description provided for @kanaOrigin.
  ///
  /// In en, this message translates to:
  /// **'Born from the kanji {kanji}'**
  String kanaOrigin(String kanji);

  /// No description provided for @kanaStrokes.
  ///
  /// In en, this message translates to:
  /// **'Stroke order'**
  String get kanaStrokes;

  /// No description provided for @kanaReadTitle.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get kanaReadTitle;

  /// No description provided for @kanaReadBlurb.
  ///
  /// In en, this message translates to:
  /// **'Short texts written only in kana. Read them, then check.'**
  String get kanaReadBlurb;

  /// No description provided for @kanaReadSound.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get kanaReadSound;

  /// No description provided for @kanaReadMeaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get kanaReadMeaning;

  /// No description provided for @kanaExamTitle.
  ///
  /// In en, this message translates to:
  /// **'Kana exam'**
  String get kanaExamTitle;

  /// No description provided for @kanaExamBlurb.
  ///
  /// In en, this message translates to:
  /// **'24 questions on hiragana and katakana. Get 20 right to graduate.'**
  String get kanaExamBlurb;

  /// No description provided for @kanaExamAskSound.
  ///
  /// In en, this message translates to:
  /// **'What sound is this?'**
  String get kanaExamAskSound;

  /// No description provided for @kanaExamAskKana.
  ///
  /// In en, this message translates to:
  /// **'Which kana is “{sound}”?'**
  String kanaExamAskKana(String sound);

  /// No description provided for @kanaExamAskWord.
  ///
  /// In en, this message translates to:
  /// **'How is this word read?'**
  String get kanaExamAskWord;

  /// No description provided for @kanaExamProgress.
  ///
  /// In en, this message translates to:
  /// **'Question {n} of {total}'**
  String kanaExamProgress(int n, int total);

  /// No description provided for @kanaExamPassedText.
  ///
  /// In en, this message translates to:
  /// **'Passed: {score} of {total}. You can read kana!'**
  String kanaExamPassedText(int score, int total);

  /// No description provided for @kanaExamFailedText.
  ///
  /// In en, this message translates to:
  /// **'{score} of {total}. You need {need} to pass: go over the lessons and try again.'**
  String kanaExamFailedText(int score, int total, int need);

  /// No description provided for @kanaExamRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get kanaExamRetry;

  /// No description provided for @kanaExamDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get kanaExamDone;

  /// No description provided for @kanaExamPassedBadge.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get kanaExamPassedBadge;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'en',
    'es',
    'hi',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'hi':
      return AppLocalizationsHi();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
