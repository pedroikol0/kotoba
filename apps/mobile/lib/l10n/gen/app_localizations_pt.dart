// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get levelBeginner => 'Iniciante';

  @override
  String get levelElementary => 'Elementar';

  @override
  String get levelIntermediate => 'Intermediário';

  @override
  String get levelPreAdvanced => 'Pré-avançado';

  @override
  String get levelAdvanced => 'Avançado';

  @override
  String get shelves => 'Estantes';

  @override
  String get settings => 'Configurações';

  @override
  String get credits => 'Créditos';

  @override
  String get slowAndSteady => 'Devagar e sempre.';

  @override
  String get tagline => 'Aprenda. Japonês.';

  @override
  String get today => 'Hoje';

  @override
  String get reviewsDueNewKanji => 'Revisões pendentes  +  kanji novos';

  @override
  String get startSession => 'Iniciar sessão';

  @override
  String get allDoneToday => 'Tudo feito por hoje';

  @override
  String allDoneNext(String when) {
    return 'Tudo feito  ·  próxima $when';
  }

  @override
  String get seen => 'Vistos';

  @override
  String get known => 'Sabidos';

  @override
  String get reviews => 'Revisões';

  @override
  String get weekMon => 'seg';

  @override
  String get weekTue => 'ter';

  @override
  String get weekWed => 'qua';

  @override
  String get weekThu => 'qui';

  @override
  String get weekFri => 'sex';

  @override
  String get weekSat => 'sáb';

  @override
  String get weekSun => 'dom';

  @override
  String daysInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dias seguidos',
      one: 'Dia seguido',
    );
    return '$_temp0';
  }

  @override
  String get missedDayForgiven => 'Um dia perdido é perdoado.';

  @override
  String get kanjiOfTheDay => 'Kanji do dia';

  @override
  String strokeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n traços',
      one: '1 traço',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'Em breve';

  @override
  String jlptLevel(String level) {
    return 'JLPT $level';
  }

  @override
  String get undoLastAnswer => 'Desfazer última resposta';

  @override
  String get gestureHint => '↑ pular   ↓ desfazer';

  @override
  String get swipeToAnswer => 'Arraste o cartão';

  @override
  String get phaseNew => 'Novo';

  @override
  String get phaseLearning => 'Aprendendo';

  @override
  String get phaseReview => 'Revisão';

  @override
  String get phaseRelearning => 'Reaprendendo';

  @override
  String get nothingDue => 'Nada pendente';

  @override
  String get sessionComplete => 'Sessão concluída';

  @override
  String get answersLabel => 'Respostas';

  @override
  String answeredSummary(int n, int newCount) {
    String _temp0 = intl.Intl.pluralLogic(
      newCount,
      locale: localeName,
      other: ' · $newCount novas',
      one: ' · 1 nova',
      zero: '',
    );
    return '$n$_temp0';
  }

  @override
  String get nextLabel => 'Próxima';

  @override
  String get nothingScheduled => 'nada agendado';

  @override
  String get backToShelves => 'Voltar às estantes';

  @override
  String remainingLeft(int n) {
    return '$n restantes';
  }

  @override
  String lockedPassQuiz(String name) {
    return 'Passe no quiz «$name» para liberar mais kanji.';
  }

  @override
  String get tapToReveal => 'Toque para revelar';

  @override
  String get detailsAndStrokeOrder => 'Detalhes e ordem dos traços';

  @override
  String get labelOn => 'On';

  @override
  String get labelKun => 'Kun';

  @override
  String get strokesLabel => 'Traços';

  @override
  String get wordLabel => 'Palavra';

  @override
  String get ratingAgain => 'De novo';

  @override
  String get ratingGood => 'Bom';

  @override
  String get listen => 'Ouvir';

  @override
  String get flipCard => 'Virar cartão';

  @override
  String get skipCard => 'Pular cartão';

  @override
  String get undoAnswer => 'Desfazer';

  @override
  String cardFrontLabel(String kanji) {
    return 'Cartão de $kanji. Toque duas vezes para revelar a resposta.';
  }

  @override
  String durMinutes(String n) {
    return '$n min';
  }

  @override
  String durHours(String n) {
    return '$n h';
  }

  @override
  String durDays(String n) {
    return '$n d';
  }

  @override
  String durMonths(String n) {
    return '$n m';
  }

  @override
  String durYears(String n) {
    return '$n a';
  }

  @override
  String get whenNow => 'agora';

  @override
  String whenInMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'em $n minutos',
      one: 'em 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String whenTodayAt(String time) {
    return 'hoje às $time';
  }

  @override
  String get whenTomorrow => 'amanhã';

  @override
  String whenInDays(int n) {
    return 'em $n dias';
  }

  @override
  String get sectionMeanings => 'Significados';

  @override
  String get sectionReadings => 'Leituras';

  @override
  String get sectionCommonWords => 'Palavras comuns';

  @override
  String get sectionExamples => 'Exemplos';

  @override
  String get tapKanjiHint =>
      'Toque em qualquer kanji para ver a leitura e o significado.';

  @override
  String get sectionStrokeOrder => 'Ordem dos traços';

  @override
  String get infoRadical => 'Radical';

  @override
  String get infoCode => 'Código';

  @override
  String get onyomi => 'On\'yomi';

  @override
  String get kunyomi => 'Kun\'yomi';

  @override
  String get noWords => 'Nenhuma palavra listada';

  @override
  String get noExamples => 'Nenhum exemplo listado';

  @override
  String get noStrokeData => 'Sem dados de traços para este kanji';

  @override
  String tatoebaNumber(String id) {
    return 'Tatoeba #$id';
  }

  @override
  String get replay => 'Repetir';

  @override
  String get romaji => 'Romaji';

  @override
  String get meaningLabel => 'Significado';

  @override
  String get usualReadings => 'Leituras comuns';

  @override
  String readAsPartOf(String word) {
    return 'lido como parte de $word';
  }

  @override
  String get noDataForKanji => 'Sem dados para este kanji.';

  @override
  String get modulesTitle => 'Módulos';

  @override
  String get modulesBlurb =>
      'Aprenda os kanji de um módulo e passe no quiz para abrir o próximo.';

  @override
  String get testModeBanner => 'Modo de teste · abrir todos os quizzes agora';

  @override
  String get resetQuizResults => 'Zerar resultados dos quizzes';

  @override
  String studyLevelKanji(String level) {
    return 'Estudar kanji $level';
  }

  @override
  String kanjiLearned(int seen, int total) {
    return '$seen / $total kanji aprendidos';
  }

  @override
  String lockedPassFirst(String name) {
    return 'Bloqueado · passe em «$name» primeiro';
  }

  @override
  String learnMoreToUnlock(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Aprenda mais $n kanji para liberar o quiz',
      one: 'Aprenda mais 1 kanji para liberar o quiz',
    );
    return '$_temp0';
  }

  @override
  String quizPassed(int best) {
    return 'Aprovado $best/6 · tente outra história';
  }

  @override
  String quizBest(int best, int need) {
    return 'Melhor $best/6 · precisa de $need · tente de novo';
  }

  @override
  String quizTake(int need) {
    return 'Fazer o quiz · precisa de $need/6';
  }

  @override
  String quizTitle(String name) {
    return 'Quiz · $name';
  }

  @override
  String get seeResult => 'Ver resultado';

  @override
  String get questionRead => 'Como se lê isto?';

  @override
  String get questionWord => 'Que palavra é esta?';

  @override
  String get questionMeaning => 'O que isto significa?';

  @override
  String get modulePassed => 'Módulo concluído';

  @override
  String get notYet => 'Ainda não';

  @override
  String get lastModuleOfLevel => 'Esse foi o último módulo deste nível.';

  @override
  String get nextModuleOpen => 'O próximo módulo foi aberto.';

  @override
  String needToPass(int n) {
    return 'Você precisa de $n para passar. Leia a história abaixo e tente de novo com uma nova.';
  }

  @override
  String get theStory => 'A história';

  @override
  String get theWords => 'As palavras';

  @override
  String get backToModules => 'Voltar aos módulos';

  @override
  String get tryNewStory => 'Tentar uma nova história';

  @override
  String get creditsIntro =>
      'O Kippu se apoia em dados abertos feitos por outras pessoas. Obrigado a todas elas.';

  @override
  String get creditsLicenceNote =>
      'O conteúdo derivado de fontes CC BY-SA mantém a mesma licença. O código do app é MIT.';

  @override
  String get creditKanjiWords => 'Kanji e palavras';

  @override
  String get creditKanjiWordsBody =>
      'Electronic Dictionary Research and Development Group, servido por meio do kanjiapi.dev.';

  @override
  String get creditStrokeOrder => 'Ordem dos traços';

  @override
  String get creditStrokeBody => 'Ulrich Apel e colaboradores.';

  @override
  String get creditSentences => 'Frases de exemplo';

  @override
  String get creditSentencesBody =>
      'Frases e traduções escritas por colaboradores do Tatoeba. Cada frase mostra seu número no Tatoeba.';

  @override
  String get creditTypeface => 'Tipografia';

  @override
  String get creditTypefaceBody => 'Fontworks Inc. e colaboradores.';

  @override
  String get creditMono => 'Fonte monoespaçada';

  @override
  String get creditMonoBody => 'IBM Corp. e colaboradores.';

  @override
  String get creditSrs => 'Repetição espaçada';

  @override
  String get creditSrsBody =>
      'O algoritmo de agendamento de Jarrett Ye e do projeto open-spaced-repetition, reimplementado aqui a partir da descrição publicada.';

  @override
  String get voiceTitle => 'Voz';

  @override
  String get voiceHint => 'Toque em uma para ouvir e escolher.';

  @override
  String get noJapaneseVoices =>
      'Nenhuma voz japonesa encontrada neste dispositivo.';

  @override
  String get onlineVoice => 'voz online';

  @override
  String get voiceAutomatic => 'Automática';

  @override
  String get loadErrorTitle => 'Não foi possível carregar os kanji';

  @override
  String get loadErrorBody =>
      'Algo deu errado ao ler os dados de estudo. Tente de novo; se continuar, feche o app e abra novamente.';

  @override
  String get tryAgain => 'Tentar de novo';

  @override
  String get sectionLook => 'Aparência';

  @override
  String get sectionStudy => 'Estudo';

  @override
  String get sectionCard => 'Cartão';

  @override
  String get sectionData => 'Seus dados';

  @override
  String get sectionAbout => 'Sobre';

  @override
  String get language => 'Idioma';

  @override
  String get languageHint =>
      'Botões, menus, significados dos kanji e módulos do N5. As frases de exemplo e a maioria das palavras acima do N5 continuam em inglês.';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get theme => 'Tema';

  @override
  String get themePaper => 'Papel';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeHintPaper => 'Tinta preta em papel branco.';

  @override
  String get themeHintDark =>
      'Tinta clara em folha escura, confortável para os olhos à noite.';

  @override
  String get themeHintSystem =>
      'Segue seu dispositivo: papel de dia, escuro à noite.';

  @override
  String get textSize => 'Tamanho do texto';

  @override
  String get textSizeHint => 'Aumenta ou diminui todos os textos do app.';

  @override
  String get sizeSmall => 'Pequeno';

  @override
  String get sizeNormal => 'Normal';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeHuge => 'Enorme';

  @override
  String get newPerDay => 'Kanji novos por dia';

  @override
  String get newPerDayHint => 'Quantos kanji você começa a cada dia.';

  @override
  String get reviewsPerDay => 'Revisões por dia';

  @override
  String get reviewsPerDayHint =>
      'O que sobrar fica para amanhã. Com o dia cheio, entram menos kanji novos.';

  @override
  String get limitAll => 'Todas';

  @override
  String get cardOrder => 'Ordem dos cartões';

  @override
  String get cardOrderHint => 'Com o que a sessão começa.';

  @override
  String get orderDueFirst => 'Revisões primeiro';

  @override
  String get orderNewFirst => 'Novos primeiro';

  @override
  String get orderMixed => 'Misturado';

  @override
  String get targetMemory => 'Memória-alvo';

  @override
  String get targetMemoryHigh => 'Lembra quase tudo, com muito mais revisões.';

  @override
  String get targetMemoryMid => 'Equilibrado: a configuração recomendada.';

  @override
  String get targetMemoryLow => 'Menos revisões; você esquecerá um pouco mais.';

  @override
  String get missedReturns => 'Cartão errado volta em';

  @override
  String get missedReturnsHint => 'Minutos antes de um cartão errado voltar.';

  @override
  String get autoPlay => 'Ler em voz alta ao revelar';

  @override
  String get autoPlayHint => 'Toca a leitura ao virar o cartão.';

  @override
  String get showIntervals => 'Mostrar próxima revisão';

  @override
  String get showIntervalsHint => 'Os 10 min / 1 d / 4 d sob cada resposta.';

  @override
  String get gestureHints => 'Dicas de gestos';

  @override
  String get gestureHintsHint =>
      'O lembrete de pular / desfazer / virar sob o cartão.';

  @override
  String get vibration => 'Vibração';

  @override
  String get vibrationHint => 'Uma leve vibração ao tocar e deslizar.';

  @override
  String get reduceMotion => 'Reduzir movimento';

  @override
  String get reduceMotionHint => 'Vira o cartão instantaneamente.';

  @override
  String get choose => 'Escolher';

  @override
  String get copy => 'Copiar';

  @override
  String get paste => 'Colar';

  @override
  String get reset => 'Redefinir';

  @override
  String get erase => 'Apagar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get restore => 'Restaurar';

  @override
  String get copyBackup => 'Copiar backup';

  @override
  String get copyBackupHint =>
      'Coloca todo o seu progresso na área de transferência como texto.';

  @override
  String get restoreBackup => 'Restaurar backup';

  @override
  String get restoreBackupHint =>
      'Substitui seu progresso por um backup copiado.';

  @override
  String get resetSettings => 'Redefinir configurações';

  @override
  String get resetSettingsHint => 'Volta ao padrão. O progresso é mantido.';

  @override
  String get eraseProgress => 'Apagar todo o progresso';

  @override
  String get eraseProgressHint =>
      'Apaga todos os cartões, a sequência e os resultados dos quizzes.';

  @override
  String get backupCopied => 'Backup copiado. Cole em um lugar seguro.';

  @override
  String get noBackupOnClipboard =>
      'A área de transferência não tem um backup do Kippu.';

  @override
  String get restoreTitle => 'Restaurar este backup?';

  @override
  String get restoreBody => 'Seu progresso atual será substituído.';

  @override
  String restoredCards(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cartões restaurados.',
      one: '1 cartão restaurado.',
    );
    return '$_temp0';
  }

  @override
  String get resetSettingsTitle => 'Redefinir configurações?';

  @override
  String get resetSettingsBody => 'Cada opção volta ao padrão.';

  @override
  String get settingsWereReset => 'Configurações redefinidas.';

  @override
  String get eraseTitle => 'Apagar todo o progresso?';

  @override
  String get eraseBody =>
      'Isso não pode ser desfeito. Copie um backup antes, se talvez queira recuperar.';

  @override
  String get progressErased => 'Progresso apagado.';

  @override
  String get designAssets => 'Recursos de design';

  @override
  String get designAssetsHint => 'Logo, cores e peças do cartão para artes.';

  @override
  String get open => 'Abrir';

  @override
  String get kanaDojo => 'Dojo de kana';

  @override
  String get kanaOptional => 'opcional';

  @override
  String kanaMastered(int seen, int total) {
    return '$seen/$total dominados';
  }

  @override
  String get hiragana => 'Hiragana';

  @override
  String get katakana => 'Katakana';

  @override
  String get kanaDakuten => 'Incluir dakuten (が ぱ)';

  @override
  String get timeAttack => 'Contra o relógio';

  @override
  String get timeAttackBlurb =>
      'Todos os kana, o mais rápido que puder. Um erro custa 5 segundos.';

  @override
  String get kanaChartHint =>
      'Toque em um kana para ouvir. ▶ treina uma linha.';

  @override
  String get kanaPracticeRow => 'Treinar linha';

  @override
  String get kanaStudyHint => 'Toque no círculo para ouvir.';

  @override
  String get kanaStart => 'Começar';

  @override
  String get kanaTap => 'Tocar';

  @override
  String get kanaType => 'Digitar';

  @override
  String get kanaTypeHint => 'digite a leitura';

  @override
  String get kanaPickOne => 'Escolha pelo menos um.';

  @override
  String get kanaNoBest => 'Ainda sem recorde.';

  @override
  String kanaBest(String time) {
    return 'Recorde: $time';
  }

  @override
  String kanaLeft(int n) {
    return 'faltam $n';
  }

  @override
  String get kanaPenalty => '+5 s';

  @override
  String get kanaNewRecord => 'Novo recorde';

  @override
  String kanaMistakes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n erros',
      one: '1 erro',
      zero: 'Nenhum erro',
    );
    return '$_temp0';
  }

  @override
  String get kanaPlayAgain => 'Jogar de novo';

  @override
  String get kanaBackToDojo => 'Voltar ao dojo';

  @override
  String get kanaLearn => 'Aprender';

  @override
  String get kanaLearnBlurb =>
      'Uma linha por vez: veja, ouça e depois pratique.';

  @override
  String get kanaPracticeMix =>
      'Inclui alguns kana de linhas anteriores que ainda precisam de reforço.';

  @override
  String get kanaLineKnown =>
      'Você já sabe esta linha. Volte amanhã para ela não esfriar.';

  @override
  String get kanaLineNotYet =>
      'Ainda não firmou. Mais uma rodada sem erros e ela é sua.';

  @override
  String get kanaMore => 'Mais';

  @override
  String get kanaLess => 'Menos';

  @override
  String kanaKnownOf(int known, int total) {
    return '$known de $total conhecidos';
  }

  @override
  String get kanaLearnHint =>
      'Toque numa linha para abri-la. Tudo fica nesta página.';

  @override
  String get kanaShowTable => 'Ver a tabela de kana';

  @override
  String get kanaHideTable => 'Ocultar a tabela';

  @override
  String get kanaNext => 'Próximo';

  @override
  String get kanaPrevious => 'Anterior';

  @override
  String get kanaPractise => 'Praticar';

  @override
  String get kanaNextRow => 'Próxima linha';

  @override
  String get onDefinition =>
      'A leitura que veio do chinês. Usada principalmente quando vários kanji formam uma palavra. Aqui aparece em katakana.';

  @override
  String get kunDefinition =>
      'A leitura japonesa nativa. Usada principalmente quando o kanji está sozinho ou seguido de hiragana. Aqui aparece em hiragana.';

  @override
  String get notebook => 'Caderno';

  @override
  String get saveWord => 'Salvar no caderno';

  @override
  String get savedRemove => 'Salva — remover';

  @override
  String get removeWord => 'Remover';

  @override
  String get notebookEmpty =>
      'Nenhuma palavra ainda. Toque numa palavra de uma história, ou no marcador ao lado de uma palavra, para guardá-la aqui.';

  @override
  String get newKanji => 'Kanji novo';

  @override
  String get tapWordsHint => 'Toque em uma palavra para ver o significado.';

  @override
  String get undoRestore => 'Desfazer restauração';

  @override
  String get undoRestoreHint =>
      'Traz de volta o progresso que você tinha antes de restaurar.';

  @override
  String get undoRestoreBody =>
      'O que você estudou depois da restauração será perdido.';

  @override
  String get undoRestoreDone => 'Seu progresso anterior voltou.';

  @override
  String takeQuiz(String name) {
    return 'Fazer o quiz: $name';
  }

  @override
  String get finishN5First => 'Conclua o N5 ou faça a prova';

  @override
  String levelLockedNote(String level) {
    return 'Passe em todos os quizzes do N5 para liberar kanji novos do $level.';
  }

  @override
  String get newLimitReached => 'Você já começou os kanji novos de hoje.';

  @override
  String get kanaFont => 'Fonte dos kana';

  @override
  String get kanaFontHint => 'O desenho do hiragana e do katakana.';

  @override
  String get kanaFontDigital => 'Digital';

  @override
  String get kanaFontBrush => 'Pincel';

  @override
  String get creditKana => 'Fonte dos kana';

  @override
  String get creditKanaBody =>
      'Usada no hiragana e no katakana, do projeto M+ FONTS.';

  @override
  String get alreadyKnow => 'Já sei este';

  @override
  String learnMore(int n) {
    return 'Aprender mais $n';
  }

  @override
  String get heavyDayNote =>
      'Já são muitos kanji novos para um dia: as revisões vão se acumular.';

  @override
  String examEntry(String level) {
    return 'Já sei o $level: fazer a prova';
  }

  @override
  String examTitle(String level) {
    return 'Prova de nível $level';
  }

  @override
  String get examIntro =>
      '35 questões, de 15 a 20 minutos. Para passar é preciso 80% no total e pelo menos metade de cada parte. Não dá para voltar a uma questão.';

  @override
  String get examStart => 'Começar a prova';

  @override
  String get examSecReading => 'Leitura';

  @override
  String get examSecWriting => 'Escrita';

  @override
  String get examSecContext => 'Sentido na frase';

  @override
  String get examSecPassage => 'Textos curtos';

  @override
  String get examAskReading => 'Como se lê a palavra sublinhada?';

  @override
  String get examAskWriting => 'Como se escreve a palavra sublinhada?';

  @override
  String get examAskContext => 'Qual palavra completa a frase?';

  @override
  String get examAskPassage => 'Leia e responda.';

  @override
  String get examNext => 'Próxima';

  @override
  String get examFinish => 'Terminar';

  @override
  String get examPassed => 'Você passou!';

  @override
  String examPassedBody(String level) {
    return 'O próximo nível está aberto. Os kanji até o $level contam como sabidos e voltam para revisão aos poucos; os que você errou serão ensinados.';
  }

  @override
  String get examFailed => 'Ainda não foi desta vez';

  @override
  String examRetry(String when) {
    return 'Você pode tentar de novo $when.';
  }

  @override
  String get examWeak => 'Módulos para reforçar';

  @override
  String get examLeaveTitle => 'Sair da prova?';

  @override
  String get examLeaveBody => 'Suas respostas serão perdidas.';

  @override
  String get examLeave => 'Sair';

  @override
  String examCooldown(String when) {
    return 'Prova de nível disponível de novo $when.';
  }

  @override
  String skipTitle(String level) {
    return 'Ir direto para o $level';
  }

  @override
  String skipBody(String level) {
    return 'Já sabe tudo até o $level? Faça a prova desse nível. Se passar, esses kanji contam como sabidos e o próximo nível é seu.';
  }

  @override
  String skipExam(String level) {
    return 'Fazer a prova do $level';
  }

  @override
  String get examWeakKanji => 'Kanji para reforçar';

  @override
  String get certificate => 'Certificado';

  @override
  String get certName => 'Seu nome (opcional)';

  @override
  String get certThisIs => 'Este certificado é de';

  @override
  String get certFor => 'por passar na prova de nível';

  @override
  String certScore(int score, int total) {
    return '$score de $total acertos';
  }

  @override
  String get certDisclaimer =>
      'Certificado do app Kippu. Não é o exame oficial JLPT.';

  @override
  String certShareText(String level) {
    return 'Passei na prova $level do Kippu!';
  }

  @override
  String get share => 'Compartilhar';

  @override
  String get shareAchievement => 'Compartilhar conquista';

  @override
  String get shareFailed =>
      'Não foi possível compartilhar a imagem neste aparelho.';

  @override
  String get sectionAchievements => 'Conquistas';

  @override
  String certOfLevel(String level) {
    return 'Certificado $level';
  }

  @override
  String get widgetTitle => 'Widget do kanji do dia';

  @override
  String get widgetHint => 'Coloca o kanji de hoje na tela inicial.';

  @override
  String get add => 'Adicionar';

  @override
  String get widgetManual =>
      'Adicione pela tela inicial: segure um espaço vazio e escolha Widgets.';

  @override
  String get celebrations => 'Comemorações';

  @override
  String get celebrationsHint => 'Uma animação quando você alcança um marco.';

  @override
  String get celebrateContinue => 'Continuar';

  @override
  String get celReviewTitle => 'Bilhete de hoje carimbado!';

  @override
  String celReviewDetail(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respostas nesta sessão.',
      one: '1 resposta nesta sessão.',
    );
    return '$_temp0';
  }

  @override
  String get celQuizTitle => 'Módulo concluído!';

  @override
  String celQuizDetail(String module) {
    return 'Você leu a história inteira de “$module”.';
  }

  @override
  String celExamTitle(String level) {
    return 'Você passou no $level!';
  }

  @override
  String get celExamDetail =>
      'Próxima parada: o nível seguinte. Seu certificado está pronto.';

  @override
  String get celKanaTitle => 'Desafio concluído!';

  @override
  String celKanaDetail(String time) {
    return 'Seu tempo: $time.';
  }

  @override
  String get celRecordTitle => 'Novo recorde!';

  @override
  String celRecordDetail(String time) {
    return 'Seu melhor tempo: $time.';
  }

  @override
  String celStreakTitle(int count) {
    return '$count dias seguidos!';
  }

  @override
  String get celStreakDetail => 'Devagar e sempre se chega.';

  @override
  String get practiceReview => 'Revisar estes kanji';

  @override
  String get practiceTitle => 'Revisão';

  @override
  String get practiceNote => 'Só revisão: sua agenda não muda.';

  @override
  String practiceGroup(int number) {
    return 'Grupo $number';
  }

  @override
  String get practiceDone => 'Treino concluído';

  @override
  String practiceSummary(int total, int missed) {
    return '$total kanji treinados, $missed para reforçar.';
  }

  @override
  String practiceMissed(int count) {
    return 'Só os que errei ($count)';
  }

  @override
  String get practiceAgain => 'Treinar de novo';

  @override
  String get practiceBack => 'Voltar';

  @override
  String get levelHint =>
      'Desmarque o que você não quer estudar agora. Seu progresso é mantido.';

  @override
  String levelDue(int reviews, int fresh) {
    return '$reviews para revisar · $fresh novos';
  }

  @override
  String levelReview(int count) {
    return 'Nada vencido: revisar $count marcados';
  }

  @override
  String get quizKnow => 'Já sei este módulo: fazer o quiz';

  @override
  String get breakTitle => 'Revisão finalizada';

  @override
  String breakNext(int count) {
    return 'Vamos para os kanji novos do dia: $count';
  }

  @override
  String get breakRight => 'Acertos';

  @override
  String get breakWrong => 'Erros';

  @override
  String get breakGo => 'Vamos lá';

  @override
  String get reviewsLabel => 'Revisões';

  @override
  String rightWrong(int right, int wrong) {
    return '$right acertos · $wrong erros';
  }

  @override
  String get tutSkip => 'Pular';

  @override
  String get tutNext => 'Avançar';

  @override
  String get tutStart => 'Começar';

  @override
  String get tutWelcomeTitle => 'Que bom ter você aqui';

  @override
  String get tutWelcomeBody =>
      'Aprender japonês é uma viagem, e o Kippu é o seu bilhete: きっぷ (kippu) quer dizer exatamente isso. Sem pressa e sem precisar saber nada antes.';

  @override
  String get tutCardTitle => 'Como usar o cartão';

  @override
  String get tutCardFlip =>
      'Olhe o kanji, tente lembrar e só então toque para ver a resposta.';

  @override
  String get tutCardThrow =>
      'Arraste para a direita se lembrou, para a esquerda se não lembrou.';

  @override
  String get tutCardMore =>
      'Deslize para cima para pular um cartão e para baixo para desfazer a última resposta.';

  @override
  String get tutRepeatTitle => 'Por que o kanji volta';

  @override
  String get tutRepeatBody =>
      'Um kanji novo volta no mesmo dia e depois em 1, 3 e 7 dias. Daí em diante os intervalos crescem: semanas, depois meses.';

  @override
  String get tutRepeatMiss =>
      'Errou? Sem problema: ele volta em alguns minutos e recomeça o caminho.';

  @override
  String get tutUseTitle => 'O uso recomendado';

  @override
  String get tutUseDaily =>
      'Uma vez por dia, faça a sessão inteira: primeiro as revisões, depois os kanji novos. Se as revisões encherem o dia, entram menos novos.';

  @override
  String get tutUseHonest =>
      'Seja sincero. Se hesitou e a resposta não veio, arraste para a esquerda: é isso que faz a repetição funcionar.';

  @override
  String get tutUseForgiven => 'Perdeu um dia? Um dia perdido é perdoado.';

  @override
  String get tutToday => 'Hoje';

  @override
  String get tutNew => 'novos por dia';

  @override
  String get tutReviews => 'revisões no máximo';

  @override
  String get tutMoreTitle => 'Para ir além';

  @override
  String get tutMoreModules =>
      'Abra o N5 para ver os módulos, escolher o que estudar e fazer os quizzes. Já sabe? Faça a prova e siga em frente.';

  @override
  String get tutMoreKana =>
      'O Dojo de kana ensina hiragana e katakana. Se ainda não sabe ler, comece por ele.';

  @override
  String get tutMoreSettings =>
      'Em Configurações você muda quantos kanji por dia, o visual e o som.';

  @override
  String get tutReplay => 'Tutorial';

  @override
  String get tutReplayHint => 'Como o app funciona, outra vez.';

  @override
  String get kanaHelpTitle => 'Qual a diferença entre hiragana e katakana?';

  @override
  String get kanaHelpSame =>
      'São duas escritas para os mesmos sons: あ e ア são o mesmo \"a\". Nenhuma tem significado próprio, diferente dos kanji.';

  @override
  String get kanaHelpHira =>
      'Traços arredondados. Para palavras japonesas e para a gramática que liga a frase.';

  @override
  String get kanaHelpKata =>
      'Traços retos. Para palavras de outras línguas, nomes estrangeiros, sons e destaque.';

  @override
  String get kanaHelpStart =>
      'Comece pelo hiragana: ele aparece em todo lugar.';

  @override
  String get guideTitle => 'Guia de japonês';

  @override
  String get guideStart => 'Começo';

  @override
  String get guideWriting => 'Escrita';

  @override
  String get guideGrammar => 'Gramática básica';

  @override
  String get guideAdvanced => 'Avançando';

  @override
  String get askKanaTitle => 'Você já lê hiragana e katakana?';

  @override
  String get askKanaBody =>
      'São os dois \"alfabetos\" do japonês. Todo o resto se apoia neles.';

  @override
  String get askKanaNo => 'Ainda não';

  @override
  String get askKanaNoHint => 'Começar pelo hiragana, com romaji para ajudar.';

  @override
  String get askKanaYes => 'Sim, já leio';

  @override
  String get askKanaYesHint => 'Ir direto para os kanji.';

  @override
  String get pathStamp => 'Primeiro passo';

  @override
  String get pathTitle => 'Comece pelo hiragana';

  @override
  String pathProgress(int done, int total) {
    return '$done de $total aprendidos';
  }

  @override
  String get pathContinue => 'Lições de hiragana';

  @override
  String get pathSkip => 'Pular e ir aos kanji';

  @override
  String get pathAsk => 'Ir aos kanji sem o hiragana?';

  @override
  String get pathAskBody =>
      'As leituras são escritas em kana, então terminar o hiragana antes deixa os kanji bem mais fáceis. Se quiser ir agora, o romaji ajuda.';

  @override
  String get romajiSetting => 'Romaji';

  @override
  String get romajiSettingHint =>
      'Letras latinas embaixo das leituras. Desligue quando já ler bem os kana.';

  @override
  String get tutMoreGuide =>
      'O botão (!) explica o japonês, do básico em diante, quando quiser.';

  @override
  String get guideHistory => 'História';

  @override
  String get guideSounds => 'Pronúncia';

  @override
  String get guideForeign => 'Palavras de fora';

  @override
  String get guideCuriosities => 'Curiosidades';

  @override
  String guideNext(String section) {
    return 'A seguir: $section';
  }

  @override
  String get introChapterWelcome => 'Boas-vindas';

  @override
  String get introChapterYou => 'Sobre você';

  @override
  String get introChapterHow => 'Como funciona';

  @override
  String get introChapterGo => 'Tudo pronto';

  @override
  String get introRouteTitle => 'Sua viagem';

  @override
  String get introRouteBody =>
      'Três paradas, uma de cada vez. Poucos minutos por dia já bastam.';

  @override
  String get introStopSounds => 'Os sons';

  @override
  String get introStopSoundsHint =>
      'Hiragana e katakana, as duas escritas de sons.';

  @override
  String get introStopKanji => 'Os kanji';

  @override
  String get introStopKanjiHint =>
      'Do N5 em diante, poucos novos por dia, revisados na hora certa.';

  @override
  String get introStopLanguage => 'O idioma';

  @override
  String get introStopLanguageHint =>
      'Pronúncia, história, gramática e curiosidades, no botão (!).';

  @override
  String get introBonVoyage => 'boa viagem';

  @override
  String get kanaLessonIntro =>
      'O japonês tem 46 sons básicos, e cada kana é um deles. Cada lição é uma linha da tabela: veja o kana, ouça e depois pratique. Uma ou duas linhas por dia já bastam. Repita cada som em voz alta e, no dia seguinte, comece com uma revisão rápida.';

  @override
  String get kanaTipShi => 'Lê-se \"shi\", como o \"x\" de \"xícara\".';

  @override
  String get kanaTipChi => 'Lê-se \"chi\", como o \"tch\" de \"tchau\".';

  @override
  String get kanaTipTsu =>
      'Lê-se \"tsu\": o \"ts\" de \"tsunami\" e um \"u\" curto.';

  @override
  String get kanaTipFu =>
      'Lê-se \"fu\", mas suave: sopre entre os lábios, sem encostar os dentes.';

  @override
  String get kanaTipHa =>
      'Lê-se \"ha\". Como partícula que marca o tema, lê-se \"wa\": watashi wa.';

  @override
  String get kanaTipHe =>
      'Lê-se \"he\". Como partícula de direção, lê-se \"e\".';

  @override
  String get kanaTipWo =>
      'Lê-se \"o\", igual ao お. Quase só aparece como a partícula que marca o objeto: hon o yomu.';

  @override
  String get kanaTipN =>
      'O único kana que não é vogal nem consoante + vogal. É um som nasal, como \"n\" ou \"m\", e ocupa um tempo inteiro.';

  @override
  String get kanaTipJi =>
      'じ e ぢ se leem \"ji\". Quase sempre você vai ver o じ.';

  @override
  String get kanaTipZu =>
      'ず e づ se leem \"zu\". Quase sempre você vai ver o ず.';

  @override
  String get kanaMarkDakuten =>
      'Os dois tracinhos ゛ (ten-ten) fazem o som vibrar na garganta.';

  @override
  String get kanaMarkHandakuten =>
      'A bolinha ゜ (maru) transforma o som de h em p.';

  @override
  String kanaSameAs(String kana) {
    return 'Mesmo som que $kana';
  }

  @override
  String get guideStudy => 'Como estudar';

  @override
  String kanaOrigin(String kanji) {
    return 'Nasceu do kanji $kanji';
  }

  @override
  String get kanaStrokes => 'Ordem dos traços';

  @override
  String get kanaReadTitle => 'Ler';

  @override
  String get kanaReadBlurb =>
      'Textos curtos escritos só com kana. Leia e depois confira.';

  @override
  String get kanaReadSound => 'Sons';

  @override
  String get kanaReadMeaning => 'Significado';

  @override
  String get kanaExamTitle => 'Prova de kana';

  @override
  String get kanaExamBlurb =>
      '24 perguntas de hiragana e katakana. Acerte 20 para se formar.';

  @override
  String get kanaExamAskSound => 'Que som é este?';

  @override
  String kanaExamAskKana(String sound) {
    return 'Qual kana é “$sound”?';
  }

  @override
  String get kanaExamAskWord => 'Como se lê esta palavra?';

  @override
  String kanaExamProgress(int n, int total) {
    return 'Pergunta $n de $total';
  }

  @override
  String kanaExamPassedText(int score, int total) {
    return 'Aprovado: $score de $total. Você sabe ler kana!';
  }

  @override
  String kanaExamFailedText(int score, int total, int need) {
    return '$score de $total. Você precisa de $need para passar: revise as lições e tente de novo.';
  }

  @override
  String get kanaExamRetry => 'Tentar de novo';

  @override
  String get kanaExamDone => 'Concluir';

  @override
  String get kanaExamPassedBadge => 'Aprovado';
}
