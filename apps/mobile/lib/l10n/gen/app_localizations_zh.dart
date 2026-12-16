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
  String get gestureHint => '↑ 跳过   ↓ 撤销';

  @override
  String get swipeToAnswer => '拖动卡片';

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
  String get ratingGood => '良好';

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
  String get languageHint => '按钮、菜单、汉字释义和 N5 单元。例句以及 N5 以上的大部分词语仍为英文。';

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
  String get reviewsPerDay => '每天复习数量';

  @override
  String get reviewsPerDayHint => '剩下的留到明天。复习排满时，新汉字会减少。';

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
  String get kanaPracticeMix => '其中包含前几行中仍不稳的几个假名。';

  @override
  String get kanaLineKnown => '这一行你已经掌握了。明天再来看看，保持新鲜。';

  @override
  String get kanaLineNotYet => '还不够牢。再无错完成一轮就掌握了。';

  @override
  String get kanaMore => '更多';

  @override
  String get kanaLess => '收起';

  @override
  String kanaKnownOf(int known, int total) {
    return '已掌握 $known / $total';
  }

  @override
  String get kanaLearnHint => '点一行即可展开，所有内容都在这一页。';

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
  String get notebookEmpty => '还没有生词。点故事里的词语，或单词旁的书签，就能保存到这里。';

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

  @override
  String get breakTitle => '复习完成';

  @override
  String breakNext(int count) {
    return '接下来是今天的新汉字：$count';
  }

  @override
  String get breakRight => '答对';

  @override
  String get breakWrong => '答错';

  @override
  String get breakGo => '开始';

  @override
  String get reviewsLabel => '复习';

  @override
  String rightWrong(int right, int wrong) {
    return '答对 $right · 答错 $wrong';
  }

  @override
  String get tutSkip => '跳过';

  @override
  String get tutNext => '下一步';

  @override
  String get tutStart => '开始使用';

  @override
  String get tutWelcomeTitle => '很高兴你来了';

  @override
  String get tutWelcomeBody =>
      '学日语是一段旅程，Kippu 就是你的车票：きっぷ（kippu）正是“车票”的意思。不用着急，也不需要任何基础。';

  @override
  String get tutCardTitle => '卡片怎么用';

  @override
  String get tutCardFlip => '先看汉字并努力回想，然后点按查看答案。';

  @override
  String get tutCardThrow => '记得就向右拖，不记得就向左拖。';

  @override
  String get tutCardMore => '上滑跳过卡片，下滑撤销上一个回答。';

  @override
  String get tutRepeatTitle => '汉字为什么会再出现';

  @override
  String get tutRepeatBody => '新汉字当天会再出现一次，然后在第 1、3、7 天。之后间隔越来越长：几周、几个月。';

  @override
  String get tutRepeatMiss => '答错了也没关系：几分钟后再来，从头开始。';

  @override
  String get tutUseTitle => '推荐用法';

  @override
  String get tutUseDaily => '每天完整做一次：先复习，再学新汉字。如果复习已经排满，新汉字会减少。';

  @override
  String get tutUseHonest => '请如实回答。犹豫了又想不起来，就向左拖，这样复习安排才准确。';

  @override
  String get tutUseForgiven => '漏了一天？连续记录可以原谅一天。';

  @override
  String get tutToday => '今天';

  @override
  String get tutNew => '每天新汉字';

  @override
  String get tutReviews => '复习上限';

  @override
  String get tutMoreTitle => '更多功能';

  @override
  String get tutMoreModules => '打开 N5 可以查看单元、选择学习内容并做测验。已经会了？直接考试通过。';

  @override
  String get tutMoreKana => '假名道场教你平假名和片假名。还不会读的话，请从这里开始。';

  @override
  String get tutMoreSettings => '在设置中可以调整每天的汉字数量、外观和声音。';

  @override
  String get tutReplay => '使用教程';

  @override
  String get tutReplayHint => '再看一遍应用的用法。';

  @override
  String get kanaHelpTitle => '平假名和片假名有什么区别？';

  @override
  String get kanaHelpSame => '它们是同一套读音的两种写法：あ 和 ア 都读 a。和汉字不同，假名本身没有意思。';

  @override
  String get kanaHelpHira => '笔画圆润。用于日语固有词和连接句子的语法成分。';

  @override
  String get kanaHelpKata => '笔画硬朗。用于外来语、外国人名、拟声词和强调。';

  @override
  String get kanaHelpStart => '建议先学平假名，它随处可见。';

  @override
  String get guideTitle => '日语指南';

  @override
  String get guideStart => '入门';

  @override
  String get guideWriting => '书写';

  @override
  String get guideGrammar => '基础语法';

  @override
  String get guideAdvanced => '进阶';

  @override
  String get askKanaTitle => '你会读平假名和片假名吗？';

  @override
  String get askKanaBody => '它们是日语的两套“字母”，其他一切都建立在它们之上。';

  @override
  String get askKanaNo => '还不会';

  @override
  String get askKanaNoHint => '从平假名开始，并用罗马字辅助。';

  @override
  String get askKanaYes => '会了';

  @override
  String get askKanaYesHint => '直接学习汉字。';

  @override
  String get pathStamp => '第一步';

  @override
  String get pathTitle => '从平假名开始';

  @override
  String pathProgress(int done, int total) {
    return '已学 $done / $total';
  }

  @override
  String get pathContinue => '平假名课程';

  @override
  String get pathSkip => '跳过，直接学汉字';

  @override
  String get pathAsk => '还没学完平假名，先学汉字？';

  @override
  String get pathAskBody => '读音用假名书写，先学完平假名会让汉字容易很多。现在就去也可以，有罗马字帮忙。';

  @override
  String get romajiSetting => '罗马字';

  @override
  String get romajiSettingHint => '在读音下方显示拉丁字母。假名熟练后请关闭。';

  @override
  String get tutMoreGuide => '(!) 按钮随时为你讲解日语，从基础开始。';

  @override
  String get guideHistory => '历史';

  @override
  String get guideSounds => '发音';

  @override
  String get guideForeign => '外来语';

  @override
  String get guideCuriosities => '趣闻';

  @override
  String guideNext(String section) {
    return '下一部分：$section';
  }

  @override
  String get introChapterWelcome => '欢迎';

  @override
  String get introChapterYou => '关于你';

  @override
  String get introChapterHow => '使用方法';

  @override
  String get introChapterGo => '准备就绪';

  @override
  String get introRouteTitle => '你的旅程';

  @override
  String get introRouteBody => '三个车站，一站一站来。每天几分钟就够了。';

  @override
  String get introStopSounds => '读音';

  @override
  String get introStopSoundsHint => '平假名和片假名，两套表音文字。';

  @override
  String get introStopKanji => '汉字';

  @override
  String get introStopKanjiHint => '从 N5 开始，每天学几个新字，适时复习。';

  @override
  String get introStopLanguage => '语言本身';

  @override
  String get introStopLanguageHint => '发音、历史、语法和趣闻，都在 (!) 按钮里。';

  @override
  String get introBonVoyage => '一路顺风';

  @override
  String get kanaLessonIntro =>
      '日语有 46 个基本音，每个假名对应一个音。每课学五十音图的一行：先看假名，听发音，再练习。每天学一到两行就足够。请大声读出每个音，第二天先快速复习。';

  @override
  String get kanaTipShi => '读 shi，近似汉语的“西”。';

  @override
  String get kanaTipChi => '读 chi，近似汉语的“七”。';

  @override
  String get kanaTipTsu => '读 tsu：先发“ts”，再接短促的 u。';

  @override
  String get kanaTipFu => '读 fu，但很轻：双唇之间吹气，牙齿不碰嘴唇。';

  @override
  String get kanaTipHa => '读 ha。作为表示主题的助词时读 wa：watashi wa。';

  @override
  String get kanaTipHe => '读 he。作为表示方向的助词时读 e。';

  @override
  String get kanaTipWo => '读 o，与 お 相同。几乎只用作表示宾语的助词：hon o yomu。';

  @override
  String get kanaTipN => '唯一既不是元音、也不是辅音加元音的假名。它是鼻音，像 n 或 m，占一整拍。';

  @override
  String get kanaTipJi => 'じ 和 ぢ 都读 ji，几乎总是用 じ。';

  @override
  String get kanaTipZu => 'ず 和 づ 都读 zu，几乎总是用 ず。';

  @override
  String get kanaMarkDakuten => '两个小点 ゛（ten-ten）让声带振动，变成浊音。';

  @override
  String get kanaMarkHandakuten => '小圆圈 ゜（maru）把 h 音变成 p 音。';

  @override
  String kanaSameAs(String kana) {
    return '与 $kana 同音';
  }

  @override
  String get guideStudy => '学习方法';

  @override
  String kanaOrigin(String kanji) {
    return '源自汉字「$kanji」';
  }

  @override
  String get kanaStrokes => '笔顺';

  @override
  String get kanaReadTitle => '阅读';

  @override
  String get kanaReadBlurb => '只用假名写成的短文。先读,再核对。';

  @override
  String get kanaReadSound => '读音';

  @override
  String get kanaReadMeaning => '意思';

  @override
  String get kanaExamTitle => '假名考试';

  @override
  String get kanaExamBlurb => '24 道平假名和片假名题,答对 20 题即通过。';

  @override
  String get kanaExamAskSound => '这个读什么?';

  @override
  String kanaExamAskKana(String sound) {
    return '哪个假名读作“$sound”?';
  }

  @override
  String get kanaExamAskWord => '这个词怎么读?';

  @override
  String kanaExamProgress(int n, int total) {
    return '第 $n 题,共 $total 题';
  }

  @override
  String kanaExamPassedText(int score, int total) {
    return '通过:$total 题答对 $score 题。你已经会读假名了!';
  }

  @override
  String kanaExamFailedText(int score, int total, int need) {
    return '$total 题答对 $score 题,需要 $need 题才能通过。复习课程后再试一次。';
  }

  @override
  String get kanaExamRetry => '再试一次';

  @override
  String get kanaExamDone => '完成';

  @override
  String get kanaExamPassedBadge => '已通过';
}
