import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../brand/dots.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../../../theme/motion.dart';
import '../../settings/app_settings.dart';

/// The pause between the reviews and the day's new kanji: ink dots swallow the
/// screen and the score of the reviews is shown on it.
Future<void> showReviewBreak(
  BuildContext context, {
  required int right,
  required int wrong,
  required int fresh,
}) {
  final still = stillness(context);
  if (AppSettings.instance.haptics) HapticFeedback.mediumImpact();
  return Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: false,
      transitionDuration: Duration(milliseconds: still ? 150 : 900),
      reverseTransitionDuration: Duration(milliseconds: still ? 150 : 500),
      pageBuilder: (_, animation, _) => ReviewBreakPage(
        cover: animation,
        right: right,
        wrong: wrong,
        fresh: fresh,
      ),
    ),
  );
}

class ReviewBreakPage extends StatelessWidget {
  const ReviewBreakPage({
    super.key,
    required this.right,
    required this.wrong,
    required this.fresh,
    this.cover = kAlwaysCompleteAnimation,
  });

  /// Reviews remembered and forgotten.
  final int right, wrong;

  /// New kanji about to start.
  final int fresh;

  /// 0 with the screen clear, 1 with it covered.
  final Animation<double> cover;

  // Black in both themes: it is the lights going down.
  static const _night = Color(0xFF0A0A0A);
  static const _white = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    void go() => Navigator.of(context).maybePop();
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter): go,
        const SingleActivator(LogicalKeyboardKey.space): go,
        const SingleActivator(LogicalKeyboardKey.escape): go,
      },
      child: Focus(
        autofocus: true,
        child: AnimatedBuilder(
          animation: cover,
          builder: (context, child) {
            final t = cover.value;
            final words = ((t - 0.55) / 0.45).clamp(0.0, 1.0);
            return CustomPaint(
              painter: _DotWipe(t),
              child: Opacity(
                opacity: words,
                child: Transform.translate(
                  offset: Offset(0, 28 * (1 - words)),
                  child: child,
                ),
              ),
            );
          },
          child: Material(
            type: MaterialType.transparency,
            child: Stack(
              children: [
                const Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 190,
                  child: ExcludeSemantics(
                    child: CustomPaint(
                      painter: DotsPainter(
                        Dots.rise,
                        color: Color(0x40FFFFFF),
                        gap: 11,
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(28),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 400),
                        child: _content(go),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(VoidCallback go) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        tr.breakTitle,
        textAlign: TextAlign.center,
        style: KText.serif(
          size: 34,
          weight: FontWeight.w700,
          color: _white,
          height: 1.1,
        ),
      ),
      const SizedBox(height: 10),
      Text(
        tr.breakNext(fresh),
        textAlign: TextAlign.center,
        style: KText.serif(
          size: 18,
          color: _white,
          style: FontStyle.italic,
          height: 1.35,
        ),
      ),
      const SizedBox(height: 32),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _score('正', tr.breakRight, right, filled: true)),
          const SizedBox(width: 14),
          Expanded(child: _score('誤', tr.breakWrong, wrong)),
        ],
      ),
      const SizedBox(height: 36),
      Semantics(
        button: true,
        child: Pressable(
          onTap: go,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            alignment: Alignment.center,
            color: _white,
            child: Text(
              tr.breakGo.toUpperCase(),
              textAlign: TextAlign.center,
              style: KText.mono(
                size: 13,
                weight: FontWeight.w700,
                letterSpacing: 3,
                color: _night,
              ),
            ),
          ),
        ),
      ),
    ],
  );

  Widget _score(String glyph, String label, int n, {bool filled = false}) {
    final fg = filled ? _night : _white;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: filled ? _white : _night,
        border: Border.all(color: _white, width: 3),
      ),
      child: Column(
        children: [
          ExcludeSemantics(
            child: Text(glyph, style: KText.serif(size: 22, color: fg)),
          ),
          CountUp(
            n,
            style: KText.serif(
              size: 56,
              weight: FontWeight.w700,
              color: fg,
              height: 1.15,
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label.toUpperCase(),
              style: KText.mono(size: 11, letterSpacing: 2, color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dots that grow from the top corner until they touch and close the screen.
class _DotWipe extends CustomPainter {
  const _DotWipe(this.t);

  final double t;

  static const _gap = 26.0;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = ReviewBreakPage._night;
    final cover = (t / 0.7).clamp(0.0, 1.0);
    if (cover >= 1) {
      canvas.drawRect(Offset.zero & size, paint);
      return;
    }
    var odd = false;
    for (var y = 0.0; y < size.height + _gap; y += _gap * 0.87) {
      for (var x = odd ? _gap / 2 : 0.0; x < size.width + _gap; x += _gap) {
        final along = (x / size.width + y / size.height) / 2;
        final grown = (cover * 2 - along).clamp(0.0, 1.0);
        if (grown > 0) {
          canvas.drawCircle(
            Offset(x, y),
            // Past 1/√3 of the gap neighbours overlap and nothing shows.
            _gap * 0.64 * math.sqrt(grown),
            paint,
          );
        }
      }
      odd = !odd;
    }
  }

  @override
  bool shouldRepaint(_DotWipe old) => old.t != t;
}
