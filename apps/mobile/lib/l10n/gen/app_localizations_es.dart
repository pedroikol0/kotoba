// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get levelBeginner => 'Principiante';

  @override
  String get levelElementary => 'Elemental';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelPreAdvanced => 'Preavanzado';

  @override
  String get levelAdvanced => 'Avanzado';

  @override
  String get shelves => 'Estantes';

  @override
  String get settings => 'Ajustes';

  @override
  String get credits => 'Créditos';

  @override
  String get slowAndSteady => 'Despacio y con constancia.';

  @override
  String get tagline => 'Aprende. Japonés.';

  @override
  String get today => 'Hoy';

  @override
  String get reviewsDueNewKanji => 'Repasos pendientes  +  kanji nuevos';

  @override
  String get startSession => 'Empezar sesión';

  @override
  String get allDoneToday => 'Todo listo por hoy';

  @override
  String allDoneNext(String when) {
    return 'Todo listo  ·  próximo $when';
  }

  @override
  String get seen => 'Vistos';

  @override
  String get known => 'Conocidos';

  @override
  String get reviews => 'Repasos';

  @override
  String get weekMon => 'lun';

  @override
  String get weekTue => 'mar';

  @override
  String get weekWed => 'mié';

  @override
  String get weekThu => 'jue';

  @override
  String get weekFri => 'vie';

  @override
  String get weekSat => 'sáb';

  @override
  String get weekSun => 'dom';

  @override
  String daysInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Días seguidos',
      one: 'Día seguido',
    );
    return '$_temp0';
  }

  @override
  String get missedDayForgiven => 'Se perdona un día perdido.';

  @override
  String get kanjiOfTheDay => 'Kanji del día';

  @override
  String strokeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trazos',
      one: '1 trazo',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'Próximamente';

  @override
  String jlptLevel(String level) {
    return 'JLPT $level';
  }

  @override
  String get undoLastAnswer => 'Deshacer última respuesta';

  @override
  String get gestureHint => '↑ saltar   ↓ deshacer';

  @override
  String get swipeToAnswer => 'Arrastra la tarjeta';

  @override
  String get phaseNew => 'Nueva';

  @override
  String get phaseLearning => 'Aprendiendo';

  @override
  String get phaseReview => 'Repaso';

  @override
  String get phaseRelearning => 'Reaprendiendo';

  @override
  String get nothingDue => 'Nada pendiente';

  @override
  String get sessionComplete => 'Sesión completada';

  @override
  String get answersLabel => 'Respuestas';

  @override
  String answeredSummary(int n, int newCount) {
    String _temp0 = intl.Intl.pluralLogic(
      newCount,
      locale: localeName,
      other: ' · $newCount nuevas',
      one: ' · 1 nueva',
      zero: '',
    );
    return '$n$_temp0';
  }

  @override
  String get nextLabel => 'Próximo';

  @override
  String get nothingScheduled => 'nada programado';

  @override
  String get backToShelves => 'Volver a los estantes';

  @override
  String remainingLeft(int n) {
    return '$n restantes';
  }

  @override
  String lockedPassQuiz(String name) {
    return 'Aprueba el cuestionario «$name» para desbloquear más kanji.';
  }

  @override
  String get tapToReveal => 'Toca para revelar';

  @override
  String get detailsAndStrokeOrder => 'Detalles y orden de trazos';

  @override
  String get labelOn => 'On';

  @override
  String get labelKun => 'Kun';

  @override
  String get strokesLabel => 'Trazos';

  @override
  String get wordLabel => 'Palabra';

  @override
  String get ratingAgain => 'Otra vez';

  @override
  String get ratingGood => 'Bien';

  @override
  String get listen => 'Escuchar';

  @override
  String get flipCard => 'Girar tarjeta';

  @override
  String get skipCard => 'Saltar tarjeta';

  @override
  String get undoAnswer => 'Deshacer';

  @override
  String cardFrontLabel(String kanji) {
    return 'Tarjeta de $kanji. Toca dos veces para ver la respuesta.';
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
  String get whenNow => 'ahora';

  @override
  String whenInMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'en $n minutos',
      one: 'en 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String whenTodayAt(String time) {
    return 'hoy a las $time';
  }

  @override
  String get whenTomorrow => 'mañana';

  @override
  String whenInDays(int n) {
    return 'en $n días';
  }

  @override
  String get sectionMeanings => 'Significados';

  @override
  String get sectionReadings => 'Lecturas';

  @override
  String get sectionCommonWords => 'Palabras comunes';

  @override
  String get sectionExamples => 'Ejemplos';

  @override
  String get tapKanjiHint =>
      'Toca cualquier kanji para ver su lectura y significado.';

  @override
  String get sectionStrokeOrder => 'Orden de trazos';

  @override
  String get infoRadical => 'Radical';

  @override
  String get infoCode => 'Código';

  @override
  String get onyomi => 'On\'yomi';

  @override
  String get kunyomi => 'Kun\'yomi';

  @override
  String get noWords => 'Sin palabras';

  @override
  String get noExamples => 'Sin ejemplos';

  @override
  String get noStrokeData => 'Sin datos de trazos para este kanji';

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
  String get usualReadings => 'Lecturas habituales';

  @override
  String readAsPartOf(String word) {
    return 'se lee como parte de $word';
  }

  @override
  String get noDataForKanji => 'Sin datos para este kanji.';

  @override
  String get modulesTitle => 'Módulos';

  @override
  String get modulesBlurb =>
      'Aprende los kanji de un módulo y aprueba su cuestionario para abrir el siguiente.';

  @override
  String get testModeBanner => 'Modo de prueba · abrir todos los cuestionarios';

  @override
  String get resetQuizResults => 'Reiniciar resultados';

  @override
  String studyLevelKanji(String level) {
    return 'Estudiar kanji $level';
  }

  @override
  String kanjiLearned(int seen, int total) {
    return '$seen / $total kanji aprendidos';
  }

  @override
  String lockedPassFirst(String name) {
    return 'Bloqueado · aprueba «$name» primero';
  }

  @override
  String learnMoreToUnlock(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Aprende $n kanji más para desbloquear el cuestionario',
      one: 'Aprende 1 kanji más para desbloquear el cuestionario',
    );
    return '$_temp0';
  }

  @override
  String quizPassed(int best) {
    return 'Aprobado $best/6 · prueba otra historia';
  }

  @override
  String quizBest(int best, int need) {
    return 'Mejor $best/6 · necesitas $need · reintenta';
  }

  @override
  String quizTake(int need) {
    return 'Hacer el cuestionario · necesitas $need/6';
  }

  @override
  String quizTitle(String name) {
    return 'Cuestionario · $name';
  }

  @override
  String get seeResult => 'Ver resultado';

  @override
  String get questionRead => '¿Cómo se lee esto?';

  @override
  String get questionWord => '¿Qué palabra es esta?';

  @override
  String get questionMeaning => '¿Qué significa esto?';

  @override
  String get modulePassed => 'Módulo aprobado';

  @override
  String get notYet => 'Todavía no';

  @override
  String get lastModuleOfLevel => 'Ese fue el último módulo de este nivel.';

  @override
  String get nextModuleOpen => 'El siguiente módulo está abierto.';

  @override
  String needToPass(int n) {
    return 'Necesitas $n para aprobar. Lee la historia de abajo y vuelve a intentarlo con una nueva.';
  }

  @override
  String get theStory => 'La historia';

  @override
  String get theWords => 'Las palabras';

  @override
  String get backToModules => 'Volver a los módulos';

  @override
  String get tryNewStory => 'Probar una historia nueva';

  @override
  String get creditsIntro =>
      'Kippu se apoya en datos abiertos creados por otras personas. Gracias a todas ellas.';

  @override
  String get creditsLicenceNote =>
      'El contenido derivado de fuentes CC BY-SA mantiene la misma licencia. El código de la app es MIT.';

  @override
  String get creditKanjiWords => 'Kanji y palabras';

  @override
  String get creditKanjiWordsBody =>
      'Electronic Dictionary Research and Development Group, servido a través de kanjiapi.dev.';

  @override
  String get creditStrokeOrder => 'Orden de trazos';

  @override
  String get creditStrokeBody => 'Ulrich Apel y colaboradores.';

  @override
  String get creditSentences => 'Frases de ejemplo';

  @override
  String get creditSentencesBody =>
      'Frases y traducciones escritas por colaboradores de Tatoeba. Cada frase muestra su número de Tatoeba.';

  @override
  String get creditTypeface => 'Tipografía';

  @override
  String get creditTypefaceBody => 'Fontworks Inc. y colaboradores.';

  @override
  String get creditMono => 'Tipografía monoespaciada';

  @override
  String get creditMonoBody => 'IBM Corp. y colaboradores.';

  @override
  String get creditSrs => 'Repetición espaciada';

  @override
  String get creditSrsBody =>
      'El algoritmo de programación de Jarrett Ye y el proyecto open-spaced-repetition, reimplementado aquí a partir de su descripción publicada.';

  @override
  String get voiceTitle => 'Voz';

  @override
  String get voiceHint => 'Toca una para escucharla y elegirla.';

  @override
  String get noJapaneseVoices =>
      'No se encontraron voces japonesas en este dispositivo.';

  @override
  String get onlineVoice => 'voz en línea';

  @override
  String get voiceAutomatic => 'Automática';

  @override
  String get loadErrorTitle => 'No se pudieron cargar los kanji';

  @override
  String get loadErrorBody =>
      'Algo salió mal al leer los datos de estudio. Inténtalo de nuevo; si sigue pasando, cierra la app y ábrela otra vez.';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get sectionLook => 'Aspecto';

  @override
  String get sectionStudy => 'Estudio';

  @override
  String get sectionCard => 'Tarjeta';

  @override
  String get sectionData => 'Tus datos';

  @override
  String get sectionAbout => 'Acerca de';

  @override
  String get language => 'Idioma';

  @override
  String get languageHint =>
      'Botones, menús, significados de los kanji y módulos de N5. Las frases de ejemplo y la mayoría de las palabras por encima de N5 siguen en inglés.';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get theme => 'Tema';

  @override
  String get themePaper => 'Papel';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeHintPaper => 'Tinta negra sobre papel blanco.';

  @override
  String get themeHintDark =>
      'Tinta clara sobre hoja oscura, cómoda para los ojos de noche.';

  @override
  String get themeHintSystem =>
      'Sigue tu dispositivo: papel de día, oscuro de noche.';

  @override
  String get textSize => 'Tamaño del texto';

  @override
  String get textSizeHint =>
      'Hace más grande o más pequeño todo el texto de la app.';

  @override
  String get sizeSmall => 'Pequeño';

  @override
  String get sizeNormal => 'Normal';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeHuge => 'Enorme';

  @override
  String get newPerDay => 'Kanji nuevos por día';

  @override
  String get newPerDayHint => 'Cuántos kanji empiezas cada día.';

  @override
  String get reviewsPerDay => 'Repasos por día';

  @override
  String get reviewsPerDayHint =>
      'Lo que sobra queda para mañana. Con el día lleno, entran menos kanji nuevos.';

  @override
  String get limitAll => 'Todos';

  @override
  String get cardOrder => 'Orden de las tarjetas';

  @override
  String get cardOrderHint => 'Con qué empieza una sesión.';

  @override
  String get orderDueFirst => 'Repasos primero';

  @override
  String get orderNewFirst => 'Nuevos primero';

  @override
  String get orderMixed => 'Mezclado';

  @override
  String get targetMemory => 'Memoria objetivo';

  @override
  String get targetMemoryHigh =>
      'Recordarás casi todo, con muchos más repasos.';

  @override
  String get targetMemoryMid => 'Equilibrado: el ajuste recomendado.';

  @override
  String get targetMemoryLow => 'Menos repasos; olvidarás un poco más.';

  @override
  String get missedReturns => 'La tarjeta fallada vuelve en';

  @override
  String get missedReturnsHint =>
      'Minutos antes de que vuelva una tarjeta que fallaste.';

  @override
  String get autoPlay => 'Leer en voz alta al revelar';

  @override
  String get autoPlayHint => 'Reproduce la lectura al girar la tarjeta.';

  @override
  String get showIntervals => 'Mostrar el próximo repaso';

  @override
  String get showIntervalsHint => 'Los 10 min / 1 d / 4 d bajo cada respuesta.';

  @override
  String get gestureHints => 'Pistas de gestos';

  @override
  String get gestureHintsHint =>
      'El recordatorio de saltar / deshacer / girar bajo la tarjeta.';

  @override
  String get vibration => 'Vibración';

  @override
  String get vibrationHint => 'Una pequeña vibración al tocar y deslizar.';

  @override
  String get reduceMotion => 'Reducir movimiento';

  @override
  String get reduceMotionHint => 'Gira la tarjeta al instante.';

  @override
  String get choose => 'Elegir';

  @override
  String get copy => 'Copiar';

  @override
  String get paste => 'Pegar';

  @override
  String get reset => 'Restablecer';

  @override
  String get erase => 'Borrar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get restore => 'Restaurar';

  @override
  String get copyBackup => 'Copiar copia de seguridad';

  @override
  String get copyBackupHint =>
      'Pone todo tu progreso en el portapapeles como texto.';

  @override
  String get restoreBackup => 'Restaurar copia de seguridad';

  @override
  String get restoreBackupHint =>
      'Reemplaza tu progreso con una copia copiada.';

  @override
  String get resetSettings => 'Restablecer ajustes';

  @override
  String get resetSettingsHint =>
      'Vuelve a los valores por defecto. El progreso se conserva.';

  @override
  String get eraseProgress => 'Borrar todo el progreso';

  @override
  String get eraseProgressHint =>
      'Elimina todas las tarjetas, la racha y los resultados.';

  @override
  String get backupCopied => 'Copia realizada. Pégala en un lugar seguro.';

  @override
  String get noBackupOnClipboard =>
      'El portapapeles no tiene una copia de Kippu.';

  @override
  String get restoreTitle => '¿Restaurar esta copia?';

  @override
  String get restoreBody => 'Tu progreso actual será reemplazado.';

  @override
  String restoredCards(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Se restauraron $n tarjetas.',
      one: 'Se restauró 1 tarjeta.',
    );
    return '$_temp0';
  }

  @override
  String get resetSettingsTitle => '¿Restablecer ajustes?';

  @override
  String get resetSettingsBody => 'Cada opción vuelve a su valor por defecto.';

  @override
  String get settingsWereReset => 'Ajustes restablecidos.';

  @override
  String get eraseTitle => '¿Borrar todo el progreso?';

  @override
  String get eraseBody =>
      'No se puede deshacer. Haz antes una copia de seguridad si quizá la quieras.';

  @override
  String get progressErased => 'Progreso borrado.';

  @override
  String get designAssets => 'Recursos de diseño';

  @override
  String get designAssetsHint =>
      'Logotipo, colores y piezas de la tarjeta para ilustraciones.';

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
  String get timeAttack => 'Contrarreloj';

  @override
  String get timeAttackBlurb =>
      'Todos los kana, lo más rápido posible. Un error cuesta 5 segundos.';

  @override
  String get kanaChartHint => 'Toca un kana para oírlo. ▶ practica una fila.';

  @override
  String get kanaPracticeRow => 'Practicar fila';

  @override
  String get kanaStudyHint => 'Toca el círculo para oírlo.';

  @override
  String get kanaStart => 'Empezar';

  @override
  String get kanaTap => 'Tocar';

  @override
  String get kanaType => 'Escribir';

  @override
  String get kanaTypeHint => 'escribe la lectura';

  @override
  String get kanaPickOne => 'Elige al menos uno.';

  @override
  String get kanaNoBest => 'Aún no hay récord.';

  @override
  String kanaBest(String time) {
    return 'Récord: $time';
  }

  @override
  String kanaLeft(int n) {
    return 'quedan $n';
  }

  @override
  String get kanaPenalty => '+5 s';

  @override
  String get kanaNewRecord => 'Nuevo récord';

  @override
  String kanaMistakes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n errores',
      one: '1 error',
      zero: 'Sin errores',
    );
    return '$_temp0';
  }

  @override
  String get kanaPlayAgain => 'Jugar otra vez';

  @override
  String get kanaBackToDojo => 'Volver al dojo';

  @override
  String get kanaLearn => 'Aprender';

  @override
  String get kanaLearnBlurb => 'Fila por fila: mira, escucha y practica.';

  @override
  String get kanaPracticeMix =>
      'Incluye algunos kana de filas anteriores que aún necesitan refuerzo.';

  @override
  String get kanaLineKnown =>
      'Ya sabes esta fila. Vuelve mañana para que no se enfríe.';

  @override
  String get kanaLineNotYet =>
      'Aún no está firme. Otra ronda sin errores y será tuya.';

  @override
  String get kanaMore => 'Más';

  @override
  String get kanaLess => 'Menos';

  @override
  String kanaKnownOf(int known, int total) {
    return '$known de $total conocidos';
  }

  @override
  String get kanaLearnHint =>
      'Toca una fila para abrirla. Todo está en esta página.';

  @override
  String get kanaShowTable => 'Ver la tabla de kana';

  @override
  String get kanaHideTable => 'Ocultar la tabla';

  @override
  String get kanaNext => 'Siguiente';

  @override
  String get kanaPrevious => 'Anterior';

  @override
  String get kanaPractise => 'Practicar';

  @override
  String get kanaNextRow => 'Siguiente fila';

  @override
  String get onDefinition =>
      'La lectura que vino del chino. Se usa sobre todo cuando varios kanji forman una palabra. Aquí va en katakana.';

  @override
  String get kunDefinition =>
      'La lectura japonesa original. Se usa sobre todo cuando el kanji va solo o seguido de hiragana. Aquí va en hiragana.';

  @override
  String get notebook => 'Cuaderno';

  @override
  String get saveWord => 'Guardar en el cuaderno';

  @override
  String get savedRemove => 'Guardada — quitar';

  @override
  String get removeWord => 'Quitar';

  @override
  String get notebookEmpty =>
      'Aún no hay palabras. Toca una palabra de una historia, o el marcador junto a una palabra, para guardarla aquí.';

  @override
  String get newKanji => 'Kanji nuevo';

  @override
  String get tapWordsHint => 'Toca una palabra para ver su significado.';

  @override
  String get undoRestore => 'Deshacer restauración';

  @override
  String get undoRestoreHint =>
      'Recupera el progreso que tenías antes de restaurar.';

  @override
  String get undoRestoreBody =>
      'Se perderá lo que hayas estudiado desde la restauración.';

  @override
  String get undoRestoreDone => 'Se recuperó tu progreso anterior.';

  @override
  String takeQuiz(String name) {
    return 'Hacer el cuestionario: $name';
  }

  @override
  String get finishN5First => 'Termina N5 o haz el examen';

  @override
  String levelLockedNote(String level) {
    return 'Aprueba todos los cuestionarios de N5 para abrir kanji nuevos de $level.';
  }

  @override
  String get newLimitReached => 'Ya empezaste los kanji nuevos de hoy.';

  @override
  String get kanaFont => 'Fuente de los kana';

  @override
  String get kanaFontHint => 'El trazo del hiragana y el katakana.';

  @override
  String get kanaFontDigital => 'Digital';

  @override
  String get kanaFontBrush => 'Pincel';

  @override
  String get creditKana => 'Fuente de los kana';

  @override
  String get creditKanaBody =>
      'Usada en hiragana y katakana, del proyecto M+ FONTS.';

  @override
  String get alreadyKnow => 'Este ya lo sé';

  @override
  String learnMore(int n) {
    return 'Aprender $n más';
  }

  @override
  String get heavyDayNote =>
      'Ya son muchos kanji nuevos para un día: se acumularán los repasos.';

  @override
  String examEntry(String level) {
    return 'Ya sé $level: hacer el examen';
  }

  @override
  String examTitle(String level) {
    return 'Examen de nivel $level';
  }

  @override
  String get examIntro =>
      '35 preguntas, de 15 a 20 minutos. Para aprobar necesitas 80% en total y al menos la mitad de cada parte. No se puede volver a una pregunta.';

  @override
  String get examStart => 'Empezar el examen';

  @override
  String get examSecReading => 'Lectura';

  @override
  String get examSecWriting => 'Escritura';

  @override
  String get examSecContext => 'Palabras en contexto';

  @override
  String get examSecPassage => 'Textos cortos';

  @override
  String get examAskReading => '¿Cómo se lee la palabra subrayada?';

  @override
  String get examAskWriting => '¿Cómo se escribe la palabra subrayada?';

  @override
  String get examAskContext => '¿Qué palabra completa la frase?';

  @override
  String get examAskPassage => 'Lee y responde.';

  @override
  String get examNext => 'Siguiente';

  @override
  String get examFinish => 'Terminar';

  @override
  String get examPassed => '¡Aprobaste!';

  @override
  String examPassedBody(String level) {
    return 'El siguiente nivel está abierto. Los kanji hasta $level cuentan como sabidos y volverán a repaso poco a poco; los que fallaste se enseñarán.';
  }

  @override
  String get examFailed => 'Todavía no';

  @override
  String examRetry(String when) {
    return 'Puedes intentarlo de nuevo $when.';
  }

  @override
  String get examWeak => 'Módulos para reforzar';

  @override
  String get examLeaveTitle => '¿Salir del examen?';

  @override
  String get examLeaveBody => 'Se perderán tus respuestas.';

  @override
  String get examLeave => 'Salir';

  @override
  String examCooldown(String when) {
    return 'El examen de nivel vuelve $when.';
  }

  @override
  String skipTitle(String level) {
    return 'Ir directo a $level';
  }

  @override
  String skipBody(String level) {
    return '¿Ya sabes todo hasta $level? Haz su examen. Si apruebas, esos kanji cuentan como sabidos y el siguiente nivel es tuyo.';
  }

  @override
  String skipExam(String level) {
    return 'Hacer el examen de $level';
  }

  @override
  String get examWeakKanji => 'Kanji para reforzar';

  @override
  String get certificate => 'Certificado';

  @override
  String get certName => 'Tu nombre (opcional)';

  @override
  String get certThisIs => 'Este certificado es de';

  @override
  String get certFor => 'por aprobar el examen de nivel';

  @override
  String certScore(int score, int total) {
    return '$score de $total aciertos';
  }

  @override
  String get certDisclaimer =>
      'Certificado de la app Kippu. No es el examen oficial JLPT.';

  @override
  String certShareText(String level) {
    return '¡Aprobé el examen $level en Kippu!';
  }

  @override
  String get share => 'Compartir';

  @override
  String get shareAchievement => 'Compartir logro';

  @override
  String get shareFailed => 'Este dispositivo no pudo compartir la imagen.';

  @override
  String get sectionAchievements => 'Logros';

  @override
  String certOfLevel(String level) {
    return 'Certificado $level';
  }

  @override
  String get widgetTitle => 'Widget del kanji del día';

  @override
  String get widgetHint => 'Pone el kanji de hoy en tu pantalla de inicio.';

  @override
  String get add => 'Añadir';

  @override
  String get widgetManual =>
      'Añádelo desde la pantalla de inicio: mantén pulsado un hueco y elige Widgets.';

  @override
  String get celebrations => 'Celebraciones';

  @override
  String get celebrationsHint => 'Una animación al alcanzar una meta.';

  @override
  String get celebrateContinue => 'Continuar';

  @override
  String get celReviewTitle => '¡Billete de hoy picado!';

  @override
  String celReviewDetail(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas en esta sesión.',
      one: '1 respuesta en esta sesión.',
    );
    return '$_temp0';
  }

  @override
  String get celQuizTitle => '¡Módulo aprobado!';

  @override
  String celQuizDetail(String module) {
    return 'Leíste toda la historia de «$module».';
  }

  @override
  String celExamTitle(String level) {
    return '¡Aprobaste el $level!';
  }

  @override
  String get celExamDetail =>
      'Próxima parada: el nivel siguiente. Tu certificado está listo.';

  @override
  String get celKanaTitle => '¡Desafío completado!';

  @override
  String celKanaDetail(String time) {
    return 'Tu tiempo: $time.';
  }

  @override
  String get celRecordTitle => '¡Nuevo récord!';

  @override
  String celRecordDetail(String time) {
    return 'Tu mejor tiempo: $time.';
  }

  @override
  String celStreakTitle(int count) {
    return '¡$count días seguidos!';
  }

  @override
  String get celStreakDetail => 'Despacio y sin parar se llega.';

  @override
  String get practiceReview => 'Repasar estos kanji';

  @override
  String get practiceTitle => 'Repaso';

  @override
  String get practiceNote => 'Solo repaso: tu calendario no cambia.';

  @override
  String practiceGroup(int number) {
    return 'Grupo $number';
  }

  @override
  String get practiceDone => 'Práctica terminada';

  @override
  String practiceSummary(int total, int missed) {
    return '$total kanji practicados, $missed por afianzar.';
  }

  @override
  String practiceMissed(int count) {
    return 'Solo los que fallé ($count)';
  }

  @override
  String get practiceAgain => 'Practicar de nuevo';

  @override
  String get practiceBack => 'Volver';

  @override
  String get levelHint =>
      'Desmarca lo que no quieras estudiar ahora. Tu progreso se conserva.';

  @override
  String levelDue(int reviews, int fresh) {
    return '$reviews por repasar · $fresh nuevos';
  }

  @override
  String levelReview(int count) {
    return 'Nada pendiente: repasar $count marcados';
  }

  @override
  String get quizKnow => 'Ya sé este módulo: hacer el cuestionario';

  @override
  String get breakTitle => 'Repaso terminado';

  @override
  String breakNext(int count) {
    return 'Ahora, los kanji nuevos de hoy: $count';
  }

  @override
  String get breakRight => 'Aciertos';

  @override
  String get breakWrong => 'Fallos';

  @override
  String get breakGo => 'Vamos';

  @override
  String get reviewsLabel => 'Repasos';

  @override
  String rightWrong(int right, int wrong) {
    return '$right aciertos · $wrong fallos';
  }

  @override
  String get tutSkip => 'Saltar';

  @override
  String get tutNext => 'Siguiente';

  @override
  String get tutStart => 'Empezar';

  @override
  String get tutWelcomeTitle => 'Qué bien que estés aquí';

  @override
  String get tutWelcomeBody =>
      'Aprender japonés es un viaje y Kippu es tu billete: きっぷ (kippu) significa justo eso. Sin prisa y sin saber nada de antemano.';

  @override
  String get tutCardTitle => 'Cómo usar la tarjeta';

  @override
  String get tutCardFlip =>
      'Mira el kanji, intenta recordarlo y luego toca para ver la respuesta.';

  @override
  String get tutCardThrow =>
      'Arrastra a la derecha si lo recordaste, a la izquierda si no.';

  @override
  String get tutCardMore =>
      'Desliza hacia arriba para saltar una tarjeta y hacia abajo para deshacer la última respuesta.';

  @override
  String get tutRepeatTitle => 'Por qué vuelve el kanji';

  @override
  String get tutRepeatBody =>
      'Un kanji nuevo vuelve el mismo día y luego a los 1, 3 y 7 días. Después los intervalos crecen: semanas y luego meses.';

  @override
  String get tutRepeatMiss =>
      '¿Fallaste? No pasa nada: vuelve en unos minutos y empieza de nuevo.';

  @override
  String get tutUseTitle => 'El uso recomendado';

  @override
  String get tutUseDaily =>
      'Una vez al día, haz la sesión entera: primero los repasos y luego los kanji nuevos. Si los repasos llenan el día, entran menos nuevos.';

  @override
  String get tutUseHonest =>
      'Sé sincero. Si dudaste y no salió, arrastra a la izquierda: así funciona la repetición.';

  @override
  String get tutUseForgiven => '¿Perdiste un día? Se te perdona uno.';

  @override
  String get tutToday => 'Hoy';

  @override
  String get tutNew => 'nuevos al día';

  @override
  String get tutReviews => 'repasos como máximo';

  @override
  String get tutMoreTitle => 'Hay más';

  @override
  String get tutMoreModules =>
      'Abre N5 para ver los módulos, elegir qué estudiar y hacer sus cuestionarios. ¿Ya lo sabes? Haz el examen y avanza.';

  @override
  String get tutMoreKana =>
      'El dojo de kana enseña hiragana y katakana. Si aún no sabes leerlos, empieza por ahí.';

  @override
  String get tutMoreSettings =>
      'En los ajustes cambias cuántos kanji al día, el aspecto y el sonido.';

  @override
  String get tutReplay => 'Tutorial';

  @override
  String get tutReplayHint => 'Cómo funciona la app, otra vez.';

  @override
  String get kanaHelpTitle => '¿En qué se diferencian hiragana y katakana?';

  @override
  String get kanaHelpSame =>
      'Son dos escrituras para los mismos sonidos: あ y ア son la misma «a». Ninguna tiene significado propio, a diferencia de los kanji.';

  @override
  String get kanaHelpHira =>
      'Trazos redondeados. Para palabras japonesas y para la gramática que une la frase.';

  @override
  String get kanaHelpKata =>
      'Trazos rectos. Para palabras de otros idiomas, nombres extranjeros, sonidos y énfasis.';

  @override
  String get kanaHelpStart =>
      'Empieza por el hiragana: aparece en todas partes.';

  @override
  String get guideTitle => 'Guía de japonés';

  @override
  String get guideStart => 'Inicio';

  @override
  String get guideWriting => 'Escritura';

  @override
  String get guideGrammar => 'Gramática básica';

  @override
  String get guideAdvanced => 'Para avanzar';

  @override
  String get askKanaTitle => '¿Ya lees hiragana y katakana?';

  @override
  String get askKanaBody =>
      'Son los dos «alfabetos» del japonés. Todo lo demás se apoya en ellos.';

  @override
  String get askKanaNo => 'Todavía no';

  @override
  String get askKanaNoHint => 'Empezar por el hiragana, con romaji como ayuda.';

  @override
  String get askKanaYes => 'Sí, ya leo';

  @override
  String get askKanaYesHint => 'Ir directo a los kanji.';

  @override
  String get pathStamp => 'Primer paso';

  @override
  String get pathTitle => 'Empieza por el hiragana';

  @override
  String pathProgress(int done, int total) {
    return '$done de $total aprendidos';
  }

  @override
  String get pathContinue => 'Lecciones de hiragana';

  @override
  String get pathSkip => 'Saltar a los kanji';

  @override
  String get pathAsk => '¿Kanji antes que hiragana?';

  @override
  String get pathAskBody =>
      'Las lecturas se escriben en kana, así que terminar antes el hiragana facilita mucho los kanji. Si quieres ir ya, el romaji te ayuda.';

  @override
  String get romajiSetting => 'Romaji';

  @override
  String get romajiSettingHint =>
      'Letras latinas bajo las lecturas. Desactívalo cuando leas bien los kana.';

  @override
  String get tutMoreGuide =>
      'El botón (!) explica el japonés, desde lo básico, cuando quieras.';

  @override
  String get guideHistory => 'Historia';

  @override
  String get guideSounds => 'Pronunciación';

  @override
  String get guideForeign => 'Palabras de fuera';

  @override
  String get guideCuriosities => 'Curiosidades';

  @override
  String guideNext(String section) {
    return 'A continuación: $section';
  }

  @override
  String get introChapterWelcome => 'Bienvenida';

  @override
  String get introChapterYou => 'Sobre ti';

  @override
  String get introChapterHow => 'Cómo funciona';

  @override
  String get introChapterGo => 'Todo listo';

  @override
  String get introRouteTitle => 'Tu viaje';

  @override
  String get introRouteBody =>
      'Tres paradas, una cada vez. Bastan unos minutos al día.';

  @override
  String get introStopSounds => 'Los sonidos';

  @override
  String get introStopSoundsHint => 'Hiragana y katakana, los dos silabarios.';

  @override
  String get introStopKanji => 'Los kanji';

  @override
  String get introStopKanjiHint =>
      'Desde el N5, unos pocos nuevos al día, repasados a tiempo.';

  @override
  String get introStopLanguage => 'El idioma';

  @override
  String get introStopLanguageHint =>
      'Pronunciación, historia, gramática y curiosidades, en el botón (!).';

  @override
  String get introBonVoyage => 'buen viaje';

  @override
  String get kanaLessonIntro =>
      'El japonés tiene 46 sonidos básicos y cada kana es uno de ellos. Cada lección es una fila de la tabla: mira el kana, escúchalo y después practica. Con una o dos filas al día basta. Repite cada sonido en voz alta y, al día siguiente, empieza con un repaso rápido.';

  @override
  String get kanaTipShi => 'Se lee «shi», como la «sh» del inglés «she».';

  @override
  String get kanaTipChi => 'Se lee «chi», como en «chico».';

  @override
  String get kanaTipTsu =>
      'Se lee «tsu»: la «ts» de «tsunami» y una «u» corta.';

  @override
  String get kanaTipFu =>
      'Se lee «fu», pero suave: sopla entre los labios, sin tocar los dientes.';

  @override
  String get kanaTipHa =>
      'Se lee «ha». Como partícula que marca el tema se lee «wa»: watashi wa.';

  @override
  String get kanaTipHe =>
      'Se lee «he». Como partícula de dirección se lee «e».';

  @override
  String get kanaTipWo =>
      'Se lee «o», igual que お. Casi solo aparece como la partícula que marca el objeto: hon o yomu.';

  @override
  String get kanaTipN =>
      'El único kana que no es vocal ni consonante + vocal. Es un sonido nasal, como «n» o «m», y ocupa un tiempo entero.';

  @override
  String get kanaTipJi => 'じ y ぢ se leen «ji». Casi siempre verás じ.';

  @override
  String get kanaTipZu => 'ず y づ se leen «zu». Casi siempre verás ず.';

  @override
  String get kanaMarkDakuten =>
      'Las dos rayitas ゛ (ten-ten) hacen vibrar el sonido en la garganta.';

  @override
  String get kanaMarkHandakuten =>
      'El circulito ゜ (maru) convierte el sonido h en p.';

  @override
  String kanaSameAs(String kana) {
    return 'El mismo sonido que $kana';
  }

  @override
  String get guideStudy => 'Cómo estudiar';

  @override
  String kanaOrigin(String kanji) {
    return 'Nació del kanji $kanji';
  }

  @override
  String get kanaStrokes => 'Orden de los trazos';

  @override
  String get kanaReadTitle => 'Leer';

  @override
  String get kanaReadBlurb =>
      'Textos cortos escritos solo con kana. Léelos y luego comprueba.';

  @override
  String get kanaReadSound => 'Sonidos';

  @override
  String get kanaReadMeaning => 'Significado';

  @override
  String get kanaExamTitle => 'Examen de kana';

  @override
  String get kanaExamBlurb =>
      '24 preguntas de hiragana y katakana. Acierta 20 para graduarte.';

  @override
  String get kanaExamAskSound => '¿Qué sonido es este?';

  @override
  String kanaExamAskKana(String sound) {
    return '¿Qué kana es “$sound”?';
  }

  @override
  String get kanaExamAskWord => '¿Cómo se lee esta palabra?';

  @override
  String kanaExamProgress(int n, int total) {
    return 'Pregunta $n de $total';
  }

  @override
  String kanaExamPassedText(int score, int total) {
    return 'Aprobado: $score de $total. ¡Ya sabes leer kana!';
  }

  @override
  String kanaExamFailedText(int score, int total, int need) {
    return '$score de $total. Necesitas $need para aprobar: repasa las lecciones e inténtalo otra vez.';
  }

  @override
  String get kanaExamRetry => 'Intentar otra vez';

  @override
  String get kanaExamDone => 'Terminar';

  @override
  String get kanaExamPassedBadge => 'Aprobado';
}
