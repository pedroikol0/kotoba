// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get levelBeginner => '入门';

  @override
  String get levelElementary => '初级';

  @override
  String get levelIntermediate => '中级';

  @override
  String get levelPreAdvanced => '中高级';

  @override
  String get levelAdvanced => '高级';

  @override
  String get shelves => '书架';

  @override
  String get settings => '设置';

  @override
  String get credits => '致谢';

  @override
  String get slowAndSteady => '慢慢来，稳稳走。';

  @override
  String get tagline => '学习日语。';

  @override
  String get today => '今天';

  @override
  String get reviewsDueNewKanji => '待复习  +  新汉字';

  @override
  String get startSession => '开始学习';

  @override
  String get allDoneToday => '今天已完成';

  @override
  String allDoneNext(String when) {
    return '已完成  ·  下次$when';
  }

  @override
  String get seen => '已见';

  @override
  String get known => '已掌握';

  @override
  String get reviews => '复习次数';

  @override
  String get weekMon => '周一';

  @override
  String get weekTue => '周二';

  @override
  String get weekWed => '周三';

  @override
  String get weekThu => '周四';

  @override
  String get weekFri => '周五';

  @override
  String get weekSat => '周六';

  @override
  String get weekSun => '周日';

  @override
  String daysInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续天数',
    );
    return '$_temp0';
  }

  @override
  String get missedDayForgiven => '漏掉一天不算中断。';

  @override
  String get kanjiOfTheDay => '今日汉字';

  @override
  String strokeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n画');
    return '$_temp0';
  }

  @override
  String get comingSoon => '即将推出';

  @override
  String jlptLevel(String level) {
    return 'JLPT $level';
  }

  @override
  String get undoLastAnswer => '撤销上一个答案';

  @override
  String get gestureHint => '↑ 跳过   ↓ 撤销   ← 重来 · 良好 →';

  @override
  String get phaseNew => '新';

  @override
  String get phaseLearning => '学习中';

  @override
  String get phaseReview => '复习';

  @override
  String get phaseRelearning => '重学';

  @override
  String get nothingDue => '没有待办';

  @override
  String get sessionComplete => '学习完成';

  @override
  String get answersLabel => '回答';

  @override
  String answeredSummary(int n, int newCount) {
    String _temp0 = intl.Intl.pluralLogic(
      newCount,
      locale: localeName,
      other: ' · 新增 $newCount',
      zero: '',
    );
    return '$n$_temp0';
  }

  @override
  String get nextLabel => '下一次';

  @override
  String get nothingScheduled => '暂无安排';

  @override
  String get backToShelves => '返回书架';

  @override
  String remainingLeft(int n) {
    return '剩余 $n';
  }

  @override
  String lockedPassQuiz(String name) {
    return '通过“$name”测验即可解锁更多汉字。';
  }

  @override
  String get tapToReveal => '点按翻面';

  @override
  String get detailsAndStrokeOrder => '详情与笔顺';

  @override
  String get labelOn => '音读';

  @override
  String get labelKun => '训读';

  @override
  String get strokesLabel => '笔画';

  @override
  String get wordLabel => '词语';

  @override
  String get ratingAgain => '重来';

  @override
  String get ratingHard => '困难';

  @override
  String get ratingGood => '良好';

  @override
  String get ratingEasy => '简单';

  @override
  String get listen => '收听';

  @override
  String get flipCard => '翻转卡片';

  @override
  String get skipCard => '跳过卡片';

  @override
  String get undoAnswer => '撤销';

  @override
  String cardFrontLabel(String kanji) {
    return '$kanji 的卡片。双击查看答案。';
  }

  @override
  String durMinutes(String n) {
    return '$n分';
  }

  @override
  String durHours(String n) {
    return '$n小时';
  }

  @override
  String durDays(String n) {
    return '$n天';
  }

  @override
  String durMonths(String n) {
    return '$n个月';
  }

  @override
  String durYears(String n) {
    return '$n年';
  }

  @override
  String get whenNow => '现在';

  @override
  String whenInMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 分钟后',
    );
    return '$_temp0';
  }

  @override
  String whenTodayAt(String time) {
    return '今天 $time';
  }

  @override
  String get whenTomorrow => '明天';

  @override
  String whenInDays(int n) {
    return '$n 天后';
  }

  @override
  String get sectionMeanings => '含义';

  @override
  String get sectionReadings => '读音';

  @override
  String get sectionCommonWords => '常用词';

  @override
  String get sectionExamples => '例句';

  @override
  String get tapKanjiHint => '点按任意汉字查看读音和含义。';

  @override
  String get sectionStrokeOrder => '笔顺';

  @override
  String get infoRadical => '部首';

  @override
  String get infoCode => '编码';

  @override
  String get onyomi => '音读';

  @override
  String get kunyomi => '训读';

  @override
  String get noWords => '暂无词语';

  @override
  String get noExamples => '暂无例句';

  @override
  String get noStrokeData => '此汉字暂无笔顺数据';

  @override
  String tatoebaNumber(String id) {
    return 'Tatoeba #$id';
  }

  @override
  String get replay => '重播';

  @override
  String get romaji => '罗马字';

  @override
  String get meaningLabel => '含义';

  @override
  String get usualReadings => '常见读音';

  @override
  String readAsPartOf(String word) {
    return '在 $word 中的读法';
  }

  @override
  String get noDataForKanji => '此汉字暂无数据。';

  @override
  String get modulesTitle => '模块';

  @override
  String get modulesBlurb => '学完一个模块的汉字，通过测验即可开启下一个模块。';

  @override
  String get testModeBanner => '测试模式 · 立即开放所有测验';

  @override
  String get resetQuizResults => '重置测验结果';

  @override
  String studyLevelKanji(String level) {
    return '学习 $level 汉字';
  }

  @override
  String kanjiLearned(int seen, int total) {
    return '已学 $seen / $total 个汉字';
  }

  @override
  String lockedPassFirst(String name) {
    return '已锁定 · 请先通过“$name”';
  }

  @override
  String learnMoreToUnlock(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '再学 $n 个汉字即可解锁测验',
    );
    return '$_temp0';
  }

  @override
  String quizPassed(int best) {
    return '已通过 $best/6 · 换个故事再试';
  }

  @override
  String quizBest(int best, int need) {
    return '最高 $best/6 · 需要 $need · 再试一次';
  }

  @override
  String quizTake(int need) {
    return '参加测验 · 需要 $need/6';
  }

  @override
  String quizTitle(String name) {
    return '测验 · $name';
  }

  @override
  String get seeResult => '查看结果';

  @override
  String get questionRead => '这个怎么读？';

  @override
  String get questionWord => '这是哪个词？';

  @override
  String get questionMeaning => '这是什么意思？';

  @override
  String get modulePassed => '模块已通过';

  @override
  String get notYet => '还没通过';

  @override
  String get lastModuleOfLevel => '这是本级别的最后一个模块。';

  @override
  String get nextModuleOpen => '下一个模块已开启。';

  @override
  String needToPass(int n) {
    return '需要答对 $n 题才能通过。读读下面的故事，再用新故事重试。';
  }

  @override
  String get theStory => '故事';

  @override
  String get theWords => '词语';

  @override
  String get backToModules => '返回模块';

  @override
  String get tryNewStory => '换个新故事';

  @override
  String get creditsIntro => 'Kippu 建立在他人创作的开放数据之上，感谢每一位贡献者。';

  @override
  String get creditsLicenceNote => '源自 CC BY-SA 来源的内容沿用相同许可。应用代码采用 MIT 许可。';

  @override
  String get creditKanjiWords => '汉字与词语';

  @override
  String get creditKanjiWordsBody =>
      'Electronic Dictionary Research and Development Group，通过 kanjiapi.dev 提供。';

  @override
  String get creditStrokeOrder => '笔顺';

  @override
  String get creditStrokeBody => 'Ulrich Apel 及贡献者。';

  @override
  String get creditSentences => '例句';

  @override
  String get creditSentencesBody => '句子与译文由 Tatoeba 贡献者撰写。每个句子都标有其 Tatoeba 编号。';

  @override
  String get creditTypeface => '字体';

  @override
  String get creditTypefaceBody => 'Fontworks Inc. 及贡献者。';

  @override
  String get creditMono => '等宽字体';

  @override
  String get creditMonoBody => 'IBM Corp. 及贡献者。';

  @override
  String get creditSrs => '间隔重复';

  @override
  String get creditSrsBody =>
      'Jarrett Ye 与 open-spaced-repetition 项目的调度算法，依据其公开说明在此重新实现。';

  @override
  String get voiceTitle => '语音';

  @override
  String get voiceHint => '点按即可试听并选择。';

  @override
  String get noJapaneseVoices => '此设备上没有找到日语语音。';

  @override
  String get onlineVoice => '在线语音';

  @override
  String get voiceAutomatic => '自动';

  @override
  String get loadErrorTitle => '无法加载汉字';

  @override
  String get loadErrorBody => '读取学习数据时出了问题。请重试；如果仍然出现，请关闭应用后重新打开。';

  @override
  String get tryAgain => '重试';

  @override
  String get sectionLook => '外观';

  @override
  String get sectionStudy => '学习';

  @override
  String get sectionCard => '卡片';

  @override
  String get sectionData => '你的数据';

  @override
  String get sectionAbout => '关于';

  @override
  String get language => '语言';

  @override
  String get languageHint => '按钮、菜单和汉字释义。词语、故事和例句保持英文，N5 以上的部分释义也是。';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get theme => '主题';

  @override
  String get themePaper => '纸张';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeHintPaper => '白纸黑字。';

  @override
  String get themeHintDark => '深色底上的浅色墨迹，夜间更护眼。';

  @override
  String get themeHintSystem => '跟随设备：白天纸张，夜间深色。';

  @override
  String get textSize => '文字大小';

  @override
  String get textSizeHint => '放大或缩小应用中的所有文字。';

  @override
  String get sizeSmall => '小';

  @override
  String get sizeNormal => '标准';

  @override
  String get sizeLarge => '大';

  @override
  String get sizeHuge => '特大';

  @override
  String get newPerDay => '每日新汉字';

  @override
  String get newPerDayHint => '每天开始学习多少个汉字。';

  @override
  String get reviewsPerSession => '每次复习数量';

  @override
  String get reviewsPerSessionHint => '限制过长的队列，剩下的留到下次。';

  @override
  String get limitAll => '全部';

  @override
  String get cardOrder => '卡片顺序';

  @override
  String get cardOrderHint => '每次学习从什么开始。';

  @override
  String get orderDueFirst => '先复习';

  @override
  String get orderNewFirst => '先学新的';

  @override
  String get orderMixed => '混合';

  @override
  String get targetMemory => '目标记忆率';

  @override
  String get targetMemoryHigh => '几乎全部记住，但复习会多很多。';

  @override
  String get targetMemoryMid => '均衡：推荐设置。';

  @override
  String get targetMemoryLow => '复习更少，但会多忘一些。';

  @override
  String get missedReturns => '答错的卡片多久后重现';

  @override
  String get missedReturnsHint => '答错的卡片再次出现前的分钟数。';

  @override
  String get autoPlay => '翻面时朗读';

  @override
  String get autoPlayHint => '翻开卡片时播放读音。';

  @override
  String get showIntervals => '显示下次复习时间';

  @override
  String get showIntervalsHint => '每个答案下方的 10分 / 1天 / 4天。';

  @override
  String get gestureHints => '手势提示';

  @override
  String get gestureHintsHint => '卡片下方的跳过 / 撤销 / 翻面提示。';

  @override
  String get vibration => '振动';

  @override
  String get vibrationHint => '点按和滑动时轻微振动。';

  @override
  String get reduceMotion => '减少动画';

  @override
  String get reduceMotionHint => '立即翻转卡片，无动画。';

  @override
  String get choose => '选择';

  @override
  String get copy => '复制';

  @override
  String get paste => '粘贴';

  @override
  String get reset => '重置';

  @override
  String get erase => '清除';

  @override
  String get cancel => '取消';

  @override
  String get restore => '恢复';

  @override
  String get copyBackup => '复制备份';

  @override
  String get copyBackupHint => '将全部进度以文本形式放入剪贴板。';

  @override
  String get restoreBackup => '恢复备份';

  @override
  String get restoreBackupHint => '用已复制的备份替换当前进度。';

  @override
  String get resetSettings => '重置设置';

  @override
  String get resetSettingsHint => '恢复默认值，进度保留。';

  @override
  String get eraseProgress => '清除全部进度';

  @override
  String get eraseProgressHint => '删除所有卡片、连续天数和测验结果。';

  @override
  String get backupCopied => '备份已复制，请粘贴保存到安全的地方。';

  @override
  String get noBackupOnClipboard => '剪贴板中没有 Kippu 备份。';

  @override
  String get restoreTitle => '恢复此备份？';

  @override
  String get restoreBody => '当前进度将被替换。';

  @override
  String restoredCards(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已恢复 $n 张卡片。',
    );
    return '$_temp0';
  }

  @override
  String get resetSettingsTitle => '重置设置？';

  @override
  String get resetSettingsBody => '所有选项都会恢复默认值。';

  @override
  String get settingsWereReset => '设置已重置。';

  @override
  String get eraseTitle => '清除全部进度？';

  @override
  String get eraseBody => '此操作无法撤销。如果以后可能需要，请先复制备份。';

  @override
  String get progressErased => '进度已清除。';

  @override
  String get designAssets => '设计素材';

  @override
  String get designAssetsHint => '用于制作图稿的标志、颜色和卡片元素。';

  @override
  String get open => '打开';

  @override
  String get kanaDojo => '假名道场';

  @override
  String get kanaOptional => '选修';

  @override
  String kanaMastered(int seen, int total) {
    return '已掌握 $seen/$total';
  }

  @override
  String get hiragana => '平假名';

  @override
  String get katakana => '片假名';

  @override
  String get kanaDakuten => '包含浊音 (が ぱ)';

  @override
  String get timeAttack => '限时挑战';

  @override
  String get timeAttackBlurb => '尽快答完所有假名。每答错一次加 5 秒。';

  @override
  String get kanaChartHint => '点击假名听读音。▶ 练习一行。';

  @override
  String get kanaPracticeRow => '练习此行';

  @override
  String get kanaStudyHint => '点击圆圈听读音。';

  @override
  String get kanaStart => '开始';

  @override
  String get kanaTap => '点选';

  @override
  String get kanaType => '输入';

  @override
  String get kanaTypeHint => '输入读音（罗马字）';

  @override
  String get kanaPickOne => '至少选择一种。';

  @override
  String get kanaNoBest => '暂无纪录。';

  @override
  String kanaBest(String time) {
    return '最佳：$time';
  }

  @override
  String kanaLeft(int n) {
    return '剩余 $n';
  }

  @override
  String get kanaPenalty => '+5秒';

  @override
  String get kanaNewRecord => '新纪录';

  @override
  String kanaMistakes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '错误 $n 次',
      zero: '全部正确',
    );
    return '$_temp0';
  }

  @override
  String get kanaPlayAgain => '再玩一次';

  @override
  String get kanaBackToDojo => '返回道场';

  @override
  String get kanaLearn => '学习';

  @override
  String get kanaLearnBlurb => '一次一行：先看、先听，再练习。';

  @override
  String get kanaLearnHint => '打开课程后才显示假名。';

  @override
  String get kanaShowTable => '显示假名表';

  @override
  String get kanaHideTable => '隐藏假名表';

  @override
  String get kanaNext => '下一个';

  @override
  String get kanaPrevious => '上一个';

  @override
  String get kanaPractise => '练习';

  @override
  String get kanaNextRow => '下一行';

  @override
  String get onDefinition => '音读：源自汉语的读音，多用于由多个汉字组成的词。这里用片假名书写。';

  @override
  String get kunDefinition => '训读：日语固有的读音，多用于汉字单独使用或后接平假名时。这里用平假名书写。';

  @override
  String get notebook => '生词本';

  @override
  String get saveWord => '加入生词本';

  @override
  String get savedRemove => '已收藏，点此移除';

  @override
  String get removeWord => '移除';

  @override
  String get notebookEmpty => '还没有生词。点故事里词语，或单词旁的书签，就能保存到这里。';

  @override
  String get newKanji => '新汉字';

  @override
  String get tapWordsHint => '点任意词语即可查看意思。';

  @override
  String get undoRestore => '撤销上次恢复';

  @override
  String get undoRestoreHint => '找回恢复备份之前的进度。';

  @override
  String get undoRestoreBody => '恢复之后学习的内容将会丢失。';

  @override
  String get undoRestoreDone => '之前的进度已找回。';

  @override
  String takeQuiz(String name) {
    return '做测验：$name';
  }

  @override
  String get finishN5First => '完成 N5 或参加考试';

  @override
  String levelLockedNote(String level) {
    return '通过所有 N5 测验后，才能学习新的 $level 汉字。';
  }

  @override
  String get newLimitReached => '今天的新汉字已经开始学了。';

  @override
  String get kanaFont => '假名字体';

  @override
  String get kanaFontHint => '平假名和片假名的字形。';

  @override
  String get kanaFontDigital => '数码';

  @override
  String get kanaFontBrush => '毛笔';

  @override
  String get creditKana => '假名字体';

  @override
  String get creditKanaBody => '用于平假名和片假名，来自 M+ FONTS 项目。';

  @override
  String get alreadyKnow => '这个我会了';

  @override
  String learnMore(int n) {
    return '再学 $n 个';
  }

  @override
  String get heavyDayNote => '今天的新汉字已经很多，复习会越积越多。';

  @override
  String examEntry(String level) {
    return '我已掌握 $level：参加考试';
  }

  @override
  String examTitle(String level) {
    return '$level 级别考试';
  }

  @override
  String get examIntro => '共 35 题，约 15 到 20 分钟。总分需达到 80%，且每部分至少答对一半。答过的题不能返回。';

  @override
  String get examStart => '开始考试';

  @override
  String get examSecReading => '读音';

  @override
  String get examSecWriting => '书写';

  @override
  String get examSecContext => '语境词汇';

  @override
  String get examSecPassage => '短文';

  @override
  String get examAskReading => '画线的词怎么读？';

  @override
  String get examAskWriting => '画线的词怎么写？';

  @override
  String get examAskContext => '哪个词能补全句子？';

  @override
  String get examAskPassage => '阅读并回答。';

  @override
  String get examNext => '下一题';

  @override
  String get examFinish => '完成';

  @override
  String get examPassed => '通过了！';

  @override
  String examPassedBody(String level) {
    return '下一级别已开放。$level 及以下的汉字算作已掌握，会陆续回来复习；答错的会重新学习。';
  }

  @override
  String get examFailed => '这次还没通过';

  @override
  String examRetry(String when) {
    return '$when可以再试。';
  }

  @override
  String get examWeak => '需要加强的单元';

  @override
  String get examLeaveTitle => '退出考试？';

  @override
  String get examLeaveBody => '作答将会丢失。';

  @override
  String get examLeave => '退出';

  @override
  String examCooldown(String when) {
    return '$when可以再次参加级别考试。';
  }

  @override
  String skipTitle(String level) {
    return '直接进入 $level';
  }

  @override
  String skipBody(String level) {
    return '$level 及以下的内容都会了吗？参加该级别考试。通过后，这些汉字算作已掌握，即可进入下一级别。';
  }

  @override
  String skipExam(String level) {
    return '参加 $level 考试';
  }

  @override
  String get examWeakKanji => '需要加强的汉字';

  @override
  String get certificate => '证书';

  @override
  String get certName => '你的名字（可选）';

  @override
  String get certThisIs => '本证书授予';

  @override
  String get certFor => '通过等级考试';

  @override
  String certScore(int score, int total) {
    return '答对 $score / $total';
  }

  @override
  String get certDisclaimer => 'Kippu 应用证书，并非官方 JLPT 考试。';

  @override
  String certShareText(String level) {
    return '我通过了 Kippu 的 $level 考试！';
  }

  @override
  String get share => '分享';

  @override
  String get shareAchievement => '分享成就';

  @override
  String get shareFailed => '此设备无法分享图片。';

  @override
  String get sectionAchievements => '成就';

  @override
  String certOfLevel(String level) {
    return '$level 证书';
  }

  @override
  String get widgetTitle => '今日汉字小组件';

  @override
  String get widgetHint => '把今天的汉字放到主屏幕上。';

  @override
  String get add => '添加';

  @override
  String get widgetManual => '请在主屏幕长按空白处，选择“小组件”添加。';

  @override
  String get celebrations => '庆祝动画';

  @override
  String get celebrationsHint => '达成目标时播放动画。';

  @override
  String get celebrateContinue => '继续';

  @override
  String get celReviewTitle => '今天的车票已检！';

  @override
  String celReviewDetail(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本次回答了 $count 次。',
    );
    return '$_temp0';
  }

  @override
  String get celQuizTitle => '单元通过！';

  @override
  String celQuizDetail(String module) {
    return '你读完了“$module”的故事。';
  }

  @override
  String celExamTitle(String level) {
    return '你通过了 $level！';
  }

  @override
  String get celExamDetail => '下一站：更高级别。证书已备好。';

  @override
  String get celKanaTitle => '挑战完成！';

  @override
  String celKanaDetail(String time) {
    return '你的用时：$time。';
  }

  @override
  String get celRecordTitle => '新纪录！';

  @override
  String celRecordDetail(String time) {
    return '你的最佳时间：$time。';
  }

  @override
  String celStreakTitle(int count) {
    return '连续 $count 天！';
  }

  @override
  String get celStreakDetail => '慢慢来，总会到站。';

  @override
  String get practiceReview => '复习这些汉字';

  @override
  String get practiceTitle => '复习';

  @override
  String get practiceNote => '仅为复习：不影响复习计划。';

  @override
  String practiceGroup(int number) {
    return '第 $number 组';
  }

  @override
  String get practiceDone => '练习完成';

  @override
  String practiceSummary(int total, int missed) {
    return '练习了 $total 个汉字，$missed 个需留意。';
  }

  @override
  String practiceMissed(int count) {
    return '只练错的（$count）';
  }

  @override
  String get practiceAgain => '再练一次';

  @override
  String get practiceBack => '返回';

  @override
  String get levelHint => '取消勾选现在不想学的内容。进度会保留。';

  @override
  String levelDue(int reviews, int fresh) {
    return '$reviews 个复习 · $fresh 个新字';
  }

  @override
  String levelReview(int count) {
    return '暂无到期：复习勾选的 $count 个';
  }

  @override
  String get quizKnow => '我会这个单元：去测验';
}
