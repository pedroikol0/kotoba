import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';

import '../../brand/dots.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../settings/app_settings.dart';
import '../share/share_image.dart';
import 'celebration_art.dart';
import 'moment.dart';

/// Shows [moment] full screen, unless celebrations are turned off.
Future<void> celebrate(BuildContext context, Moment moment) async {
  if (!AppSettings.instance.celebrations) return;
  final look = await nextLook(moment, Hive.box('srs_meta'));
  if (!context.mounted) return;
  await showCelebration(context, moment, look);
}

Future<void> showCelebration(
  BuildContext context,
  Moment moment,
  Celebration look,
) => Navigator.of(context).push(
  PageRouteBuilder<void>(
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, _, _) => CelebrationPage(moment: moment, look: look),
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  ),
);

class CelebrationPage extends StatefulWidget {
  const CelebrationPage({super.key, required this.moment, required this.look});

  final Moment moment;
  final Celebration look;

  @override
  State<CelebrationPage> createState() => _CelebrationPageState();
}

class _CelebrationPageState extends State<CelebrationPage>
    with TickerProviderStateMixin {
  late final _enter = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );
  late final _idle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );
  final _picture = GlobalKey();
  bool _started = false, _felt = false;

  /// When the art lands, to be felt in the hand.
  double get _impact => switch (widget.look) {
    Celebration.stamp => 0.45,
    Celebration.punch => 0.55,
    Celebration.train => 0.72,
    _ => 0.3,
  };

  @override
  void initState() {
    super.initState();
    _enter.addListener(() {
      if (!_felt && _enter.value >= _impact) {
        _felt = true;
        if (AppSettings.instance.haptics) HapticFeedback.mediumImpact();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (AppSettings.instance.reduceMotion ||
        MediaQuery.disableAnimationsOf(context)) {
      _felt = true;
      _enter.value = 1;
    } else {
      // A few breaths after arriving, then still, to spare the battery.
      _enter.forward().whenComplete(() {
        if (mounted) _idle.repeat(count: 3);
      });
    }
  }

  @override
  void dispose() {
    _enter.dispose();
    _idle.dispose();
    super.dispose();
  }

  Future<void> _share() async {
    final messenger = ScaffoldMessenger.of(context);
    var sent = false;
    try {
      _enter.value = 1;
      await WidgetsBinding.instance.endOfFrame;
      final boundary =
          _picture.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      sent = await shareImage(
        bytes!.buffer.asUint8List(),
        'kippu-${widget.look.name}.png',
        widget.moment.title,
      );
    } catch (e) {
      debugPrint('Could not share the celebration: $e');
    }
    if (!sent) {
      messenger.showSnackBar(SnackBar(content: Text(tr.shareFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final look = widget.look;
    final ink = look.dark ? KColors.paper : KColors.ink;
    final paper = look.dark ? KColors.ink : KColors.paper;
    // The title is already part of these two pictures.
    final quoted = look == Celebration.quote || look == Celebration.night;
    return Scaffold(
      backgroundColor: paper,
      body: AnimatedBuilder(
        animation: Listenable.merge([_enter, _idle]),
        builder: (context, _) {
          final t = _enter.value;
          final rise = Curves.easeOutCubic.transform(
            ((t - 0.5) / 0.5).clamp(0.0, 1.0),
          );
          return Column(
            children: [
              Expanded(
                // A tap on the picture skips to how it ends.
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _enter.value = 1,
                  child: RepaintBoundary(
                    key: _picture,
                    child: ClipRect(
                      child: ColoredBox(
                        color: paper,
                        child: CustomPaint(
                          painter: DotsPainter(
                            look.dots,
                            color: ink,
                            gap: 16,
                            // The dots roll in as a wave.
                            arrive: math.min(1, t * 1.5),
                            phase: _idle.value,
                          ),
                          child: SafeArea(
                            bottom: false,
                            child: SizedBox.expand(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: FittedBox(
                                  child: MediaQuery.withNoTextScaling(
                                    child: CelebrationArt(
                                      look: look,
                                      moment: widget.moment,
                                      t: t,
                                      idle: _idle.value,
                                      ink: ink,
                                      paper: paper,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // The panel holds its place and slides into it.
              ClipRect(
                child: FractionalTranslation(
                  translation: Offset(0, 1 - rise),
                  child: _panel(ink, paper, quoted),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _panel(Color ink, Color paper, bool quoted) => Container(
    width: double.infinity,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * 0.62,
    ),
    decoration: BoxDecoration(
      color: paper,
      border: Border(top: BorderSide(color: ink, width: 4)),
    ),
    child: SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 26, 20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!quoted) ...[
                  Semantics(
                    header: true,
                    child: Text(
                      widget.moment.title,
                      textAlign: TextAlign.center,
                      style: KText.serif(
                        size: 26,
                        weight: FontWeight.w700,
                        height: 1.15,
                        color: ink,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
                Text(
                  widget.moment.detail,
                  textAlign: TextAlign.center,
                  style: KText.serif(size: 16, height: 1.4, color: ink),
                ),
                const SizedBox(height: 16),
                _PressButton(
                  label: tr.celebrateContinue,
                  onTap: () => Navigator.of(context).pop(),
                  fill: ink,
                  text: paper,
                  line: ink,
                ),
                if (widget.moment.shareable) ...[
                  const SizedBox(height: 12),
                  _PressButton(
                    label: tr.share,
                    onTap: _share,
                    fill: paper,
                    text: ink,
                    line: ink,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// A button that sinks into its shadow while held.
class _PressButton extends StatefulWidget {
  const _PressButton({
    required this.label,
    required this.onTap,
    required this.fill,
    required this.text,
    required this.line,
  });

  final String label;
  final VoidCallback onTap;
  final Color fill, text, line;

  @override
  State<_PressButton> createState() => _PressButtonState();
}

class _PressButtonState extends State<_PressButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        transform: Matrix4.translationValues(_down ? 4 : 0, _down ? 4 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: widget.fill,
          border: Border.all(color: widget.line, width: 3),
          boxShadow: [
            BoxShadow(
              color: widget.line,
              offset: _down ? Offset.zero : const Offset(4, 4),
            ),
          ],
        ),
        child: Text(
          widget.label.toUpperCase(),
          textAlign: TextAlign.center,
          style: KText.mono(
            size: 13,
            weight: FontWeight.w700,
            letterSpacing: KLocale.instance.spaced ? 3 : 0,
            color: widget.text,
          ),
        ),
      ),
    ),
  );
}
