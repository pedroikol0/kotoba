import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../../brand/brand_page.dart';
import '../share/certificate_page.dart';
import '../widget/kanji_widget.dart';
import '../study/exam/exam.dart';
import '../study/exam/exam_repository.dart';
import '../study/pages/credits_page.dart';
import '../study/speech.dart';
import '../study/widgets/voice_picker.dart';
import 'app_settings.dart';
import '../tutorial/tutorial_page.dart';
import 'progress_backup.dart';
import '../../theme/motion.dart';

/// Everything the user can tune, in the app's own style. Changes apply at
/// once and are kept on the device.
/// How many questions a level exam has.
final _examSize = ExamSection.values.fold(0, (n, s) => n + s.size);

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppSettings.instance;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          tr.settings.toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListenableBuilder(
              listenable: s,
              builder: (context, _) => ListView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 56),
                children: [
                  _Heading(tr.sectionLook),
                  _Choice<String>(
                    title: tr.language,
                    hint: tr.languageHint,
                    value: s.language,
                    options: [
                      ('system', tr.languageSystem),
                      for (final (code, name) in appLanguages) (code, name),
                    ],
                    onChanged: (code) async {
                      await s.setLanguage(code);
                      KLocale.instance.select(code);
                    },
                  ),
                  _Choice<String>(
                    title: tr.theme,
                    hint: switch (s.themeName) {
                      'dark' => tr.themeHintDark,
                      'system' => tr.themeHintSystem,
                      _ => tr.themeHintPaper,
                    },
                    value: s.themeName,
                    options: [
                      ('paper', tr.themePaper),
                      ('dark', tr.themeDark),
                      ('system', tr.themeSystem),
                    ],
                    onChanged: (name) async {
                      await s.setThemeName(name);
                      KThemeController.instance.select(name);
                    },
                  ),
                  _Choice<String>(
                    title: tr.kanaFont,
                    hint: tr.kanaFontHint,
                    value: s.kanaFont,
                    options: [
                      ('digital', tr.kanaFontDigital),
                      ('mincho', tr.kanaFontBrush),
                    ],
                    onChanged: (name) async {
                      await s.setKanaFont(name);
                      selectKanaFont(name);
                    },
                  ),
                  _Choice<double>(
                    title: tr.textSize,
                    hint: tr.textSizeHint,
                    value: s.textScale,
                    options: [
                      (0.9, tr.sizeSmall),
                      (1.0, tr.sizeNormal),
                      (1.15, tr.sizeLarge),
                      (1.3, tr.sizeHuge),
                    ],
                    onChanged: s.setTextScale,
                  ),

                  _Heading(tr.sectionStudy),
                  _Choice<int>(
                    title: tr.newPerDay,
                    hint: tr.newPerDayHint,
                    value: s.newPerDay,
                    options: [
                      for (final n in AppSettings.newPerDayOptions) (n, '$n'),
                    ],
                    onChanged: s.setNewPerDay,
                  ),
                  _Choice<int>(
                    title: tr.reviewsPerDay,
                    hint: tr.reviewsPerDayHint,
                    value: s.maxReviews,
                    options: [
                      for (final n in AppSettings.maxReviewOptions)
                        (n, n == 0 ? tr.limitAll : '$n'),
                    ],
                    onChanged: s.setMaxReviews,
                  ),
                  _Choice<SessionOrder>(
                    title: tr.cardOrder,
                    hint: tr.cardOrderHint,
                    value: s.order,
                    options: [
                      (SessionOrder.dueFirst, tr.orderDueFirst),
                      (SessionOrder.newFirst, tr.orderNewFirst),
                      (SessionOrder.mixed, tr.orderMixed),
                    ],
                    onChanged: s.setOrder,
                  ),
                  _Choice<double>(
                    title: tr.targetMemory,
                    hint: s.retention >= 0.95
                        ? tr.targetMemoryHigh
                        : s.retention >= 0.9
                        ? tr.targetMemoryMid
                        : tr.targetMemoryLow,
                    value: s.retention,
                    options: [
                      for (final r in AppSettings.retentionOptions)
                        (r, '${(r * 100).round()}%'),
                    ],
                    onChanged: s.setRetention,
                  ),
                  _Choice<int>(
                    title: tr.missedReturns,
                    hint: tr.missedReturnsHint,
                    value: s.learningStep,
                    options: [
                      for (final m in AppSettings.learningStepOptions)
                        (m, tr.durMinutes('$m')),
                    ],
                    onChanged: s.setLearningStep,
                  ),

                  _Heading(tr.sectionCard),
                  _Toggle(
                    title: tr.autoPlay,
                    hint: tr.autoPlayHint,
                    value: s.autoPlay,
                    onChanged: s.setAutoPlay,
                  ),
                  _Toggle(
                    title: tr.showIntervals,
                    hint: tr.showIntervalsHint,
                    value: s.showIntervals,
                    onChanged: s.setShowIntervals,
                  ),
                  _Toggle(
                    title: tr.gestureHints,
                    hint: tr.gestureHintsHint,
                    value: s.showHints,
                    onChanged: s.setShowHints,
                  ),
                  _Toggle(
                    title: tr.romajiSetting,
                    hint: tr.romajiSettingHint,
                    value: s.romaji,
                    onChanged: s.setRomaji,
                  ),
                  _Toggle(
                    title: tr.vibration,
                    hint: tr.vibrationHint,
                    value: s.haptics,
                    onChanged: s.setHaptics,
                  ),
                  _Toggle(
                    title: tr.celebrations,
                    hint: tr.celebrationsHint,
                    value: s.celebrations,
                    onChanged: s.setCelebrations,
                  ),
                  _Toggle(
                    title: tr.reduceMotion,
                    hint: tr.reduceMotionHint,
                    value: s.reduceMotion,
                    onChanged: s.setReduceMotion,
                  ),
                  _Action(
                    title: tr.voiceTitle,
                    hint: Speech.instance.voice ?? tr.voiceAutomatic,
                    label: tr.choose,
                    onTap: () => showVoicePicker(context),
                  ),

                  _Heading(tr.sectionData),
                  _Action(
                    title: tr.copyBackup,
                    hint: tr.copyBackupHint,
                    label: tr.copy,
                    onTap: () => _copyBackup(context),
                  ),
                  _Action(
                    title: tr.restoreBackup,
                    hint: tr.restoreBackupHint,
                    label: tr.paste,
                    onTap: () => _restore(context),
                  ),
                  ValueListenableBuilder<Box>(
                    valueListenable: Hive.box(
                      'srs_meta',
                    ).listenable(keys: [ProgressBackup.beforeKey]),
                    builder: (context, _, _) => ProgressBackup().canUndoRestore
                        ? _Action(
                            title: tr.undoRestore,
                            hint: tr.undoRestoreHint,
                            label: tr.undoAnswer,
                            onTap: () => _confirm(
                              context,
                              title: tr.undoRestore,
                              body: tr.undoRestoreBody,
                              action: tr.undoAnswer,
                              run: () async {
                                await ProgressBackup().undoRestore();
                                return tr.undoRestoreDone;
                              },
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  _Action(
                    title: tr.resetSettings,
                    hint: tr.resetSettingsHint,
                    label: tr.reset,
                    onTap: () => _confirm(
                      context,
                      title: tr.resetSettingsTitle,
                      body: tr.resetSettingsBody,
                      action: tr.reset,
                      run: () async {
                        await s.reset();
                        // Back to the default language and look as well.
                        KLocale.instance.select(s.language);
                        KThemeController.instance.select(s.themeName);
                        selectKanaFont(s.kanaFont);
                        return tr.settingsWereReset;
                      },
                    ),
                  ),
                  _Action(
                    title: tr.eraseProgress,
                    hint: tr.eraseProgressHint,
                    label: tr.erase,
                    danger: true,
                    onTap: () => _confirm(
                      context,
                      title: tr.eraseTitle,
                      body: tr.eraseBody,
                      action: tr.erase,
                      run: () async {
                        await ProgressBackup().erase();
                        return tr.progressErased;
                      },
                    ),
                  ),

                  if (ExamRepository().certificates.isNotEmpty) ...[
                    _Heading(tr.sectionAchievements),
                    for (final c in ExamRepository().certificates)
                      _Action(
                        title: tr.certOfLevel(c.level),
                        hint: tr.certScore(c.score, _examSize),
                        label: tr.share,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CertificatePage(
                              level: c.level,
                              score: c.score,
                              total: _examSize,
                              date: c.at,
                            ),
                          ),
                        ),
                      ),
                  ],

                  if (hasKanjiWidget)
                    _Action(
                      title: tr.widgetTitle,
                      hint: tr.widgetHint,
                      label: tr.add,
                      onTap: () async {
                        final asked = await pinKanjiWidget();
                        if (!asked && context.mounted) {
                          _say(context, tr.widgetManual);
                        }
                      },
                    ),

                  _Heading(tr.sectionAbout),
                  _Action(
                    title: tr.tutReplay,
                    hint: tr.tutReplayHint,
                    label: tr.open,
                    onTap: () => openTutorial(context),
                  ),
                  _Action(
                    title: tr.credits,
                    hint: 'KANJIDIC2 · JMdict · KanjiVG · Tatoeba',
                    label: tr.open,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CreditsPage()),
                    ),
                  ),
                  _Action(
                    title: tr.designAssets,
                    hint: tr.designAssetsHint,
                    label: tr.open,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BrandPage()),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static void _say(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          backgroundColor: KColors.ink,
          behavior: SnackBarBehavior.floating,
          shape: const RoundedRectangleBorder(),
          content: Text(
            text,
            style: KText.mono(size: 12, color: KColors.card, letterSpacing: 1),
          ),
        ),
      );
  }

  static Future<void> _copyBackup(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: ProgressBackup().export()));
    if (context.mounted) {
      _say(context, tr.backupCopied);
    }
  }

  static Future<void> _restore(BuildContext context) async {
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text ?? '';
    if (!context.mounted) return;
    try {
      // Check it is a backup before asking to overwrite anything.
      ProgressBackup.check(text);
    } on FormatException {
      _say(context, tr.noBackupOnClipboard);
      return;
    }
    await _confirm(
      context,
      title: tr.restoreTitle,
      body: tr.restoreBody,
      action: tr.restore,
      run: () async {
        final n = await ProgressBackup().import(text);
        return tr.restoredCards(n);
      },
    );
  }

  static Future<void> _confirm(
    BuildContext context, {
    required String title,
    required String body,
    required String action,
    required Future<String> Function() run,
  }) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: KColors.card,
        shape: Border.all(color: KColors.ink, width: 4),
        title: Text(
          title,
          style: KText.serif(size: 22, weight: FontWeight.w700),
        ),
        content: Text(
          body,
          style: KText.serif(size: 16, color: KColors.inkSoft),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              tr.cancel.toUpperCase(),
              style: KText.mono(weight: FontWeight.w700),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              action.toUpperCase(),
              style: KText.mono(weight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
    if (ok != true) return;
    final message = await run();
    if (context.mounted) _say(context, message);
  }
}

class _Heading extends StatelessWidget {
  final String text;
  const _Heading(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 30, bottom: 6),
    child: KSectionLabel(text.toUpperCase()),
  );
}

/// Title and one-line explanation shared by every row.
class _RowText extends StatelessWidget {
  final String title, hint;
  const _RowText(this.title, this.hint);
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: KText.serif(size: 18, weight: FontWeight.w500)),
      const SizedBox(height: 3),
      Text(
        hint,
        style: KText.serif(
          size: 13.5,
          color: KColors.inkSoft,
          style: FontStyle.italic,
          height: 1.3,
        ),
      ),
    ],
  );
}

class _Row extends StatelessWidget {
  final Widget child;
  const _Row({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: KColors.line, width: 1)),
    ),
    child: child,
  );
}

/// One of a few options, shown as boxes you tap.
class _Choice<T> extends StatelessWidget {
  final String title, hint;
  final T value;
  final List<(T, String)> options;
  final Future<void> Function(T) onChanged;
  const _Choice({
    required this.title,
    required this.hint,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => _Row(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _RowText(title, hint),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (v, label) in options)
              Semantics(
                button: true,
                selected: v == value,
                label: '$title $label',
                child: Pressable(
                  onTap: () => onChanged(v),
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 52),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: v == value ? KColors.ink : KColors.card,
                      border: Border.all(color: KColors.ink, width: 2),
                    ),
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: KText.mono(
                        size: 12,
                        weight: FontWeight.w700,
                        letterSpacing: 1,
                        color: v == value ? KColors.card : KColors.ink,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    ),
  );
}

class _Toggle extends StatelessWidget {
  final String title, hint;
  final bool value;
  final Future<void> Function(bool) onChanged;
  const _Toggle({
    required this.title,
    required this.hint,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => _Row(
    child: Semantics(
      toggled: value,
      label: title,
      child: Pressable(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(!value),
        child: Row(
          children: [
            Expanded(child: _RowText(title, hint)),
            const SizedBox(width: 16),
            Container(
              width: 54,
              height: 30,
              padding: const EdgeInsets.all(3),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              decoration: BoxDecoration(
                color: value ? KColors.ink : KColors.card,
                border: Border.all(color: KColors.ink, width: 2.5),
              ),
              child: Container(
                width: 20,
                height: 20,
                color: value ? KColors.card : KColors.ink,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _Action extends StatelessWidget {
  final String title, hint, label;
  final VoidCallback onTap;
  final bool danger;
  const _Action({
    required this.title,
    required this.hint,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) => _Row(
    child: Row(
      children: [
        Expanded(child: _RowText(title, hint)),
        const SizedBox(width: 16),
        Pressable(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: danger ? KColors.ink : KColors.card,
              border: Border.all(color: KColors.ink, width: 2.5),
              boxShadow: [
                BoxShadow(color: KColors.ink, offset: const Offset(3, 3)),
              ],
            ),
            child: Text(
              label.toUpperCase(),
              style: KText.mono(
                size: 12,
                weight: FontWeight.w700,
                letterSpacing: 2,
                color: danger ? KColors.card : KColors.ink,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
