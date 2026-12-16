/// How things move in the app: what a touch feels like, how screens change and
/// how content arrives. Everything here keeps still when motion is turned off,
/// in the app or on the device.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../features/settings/app_settings.dart';
import 'app_theme.dart';

/// Whether to keep things still.
bool stillness(BuildContext context) =>
    AppSettings.instance.reduceMotion ||
    MediaQuery.disableAnimationsOf(context);

/// A tap target that sinks into its shadow under the finger and springs back.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.behavior = HitTestBehavior.opaque,
    this.haptic = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final HitTestBehavior behavior;

  /// Off where the action already vibrates in its own way.
  final bool haptic;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable>
    with SingleTickerProviderStateMixin {
  late final _press = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 70),
    reverseDuration: const Duration(milliseconds: 220),
  );
  late final _depth = CurvedAnimation(
    parent: _press,
    curve: Curves.easeOut,
    // Read backwards on release: a little past the rest, then home.
    reverseCurve: Curves.easeInBack,
  );
  bool _held = false;

  @override
  void initState() {
    super.initState();
    // A quick tap must still be seen going all the way down: once there, it
    // comes back unless the finger is still on it.
    _press.addStatusListener((status) {
      if (status == AnimationStatus.completed && !_held) _press.reverse();
    });
  }

  @override
  void dispose() {
    _depth.dispose();
    _press.dispose();
    super.dispose();
  }

  void _down() {
    _held = true;
    if (stillness(context)) return;
    _press.forward();
  }

  void _up() {
    _held = false;
    if (_press.isCompleted) _press.reverse();
  }

  void _tap() {
    if (widget.haptic && AppSettings.instance.haptics) {
      HapticFeedback.selectionClick();
    }
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    final on = widget.onTap != null;
    return GestureDetector(
      behavior: widget.behavior,
      onTapDown: on ? (_) => _down() : null,
      onTapUp: on ? (_) => _up() : null,
      onTapCancel: on ? _up : null,
      onTap: on ? _tap : null,
      child: MouseRegion(
        cursor: on ? SystemMouseCursors.click : MouseCursor.defer,
        child: AnimatedBuilder(
          animation: _depth,
          child: widget.child,
          builder: (context, child) {
            final d = _depth.value;
            return Transform.translate(
              offset: Offset(2.5 * d, 2.5 * d),
              child: Transform.scale(scale: 1 - 0.02 * d, child: child),
            );
          },
        ),
      ),
    );
  }
}

/// Content that rises into place when the screen opens. Give each piece the
/// next [order] to have them arrive one after another.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.order = 0});

  final Widget child;
  final int order;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late final _in = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );
  Timer? _wait;
  bool _started = false;

  // Scrolling away and back must not play it again.
  @override
  bool get wantKeepAlive => true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (stillness(context)) {
      _in.value = 1;
    } else if (widget.order == 0) {
      _in.forward();
    } else {
      _wait = Timer(Duration(milliseconds: 55 * widget.order), _in.forward);
    }
  }

  @override
  void dispose() {
    _wait?.cancel();
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return AnimatedBuilder(
      animation: _in,
      child: widget.child,
      builder: (context, child) {
        final t = Curves.easeOutCubic.transform(_in.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - t)),
            child: child,
          ),
        );
      },
    );
  }
}

/// Lands with a little bounce, like a stamp. Give it a new key to play again.
class Pop extends StatelessWidget {
  const Pop({
    super.key,
    required this.child,
    this.from = 0.6,
    this.duration = const Duration(milliseconds: 380),
  });

  final Widget child;
  final double from;
  final Duration duration;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: stillness(context) ? 1 : 0, end: 1),
    duration: duration,
    curve: Curves.easeOutBack,
    child: child,
    builder: (context, t, child) =>
        Transform.scale(scale: from + (1 - from) * t, child: child),
  );
}

/// Shakes its head each time [count] goes up.
class Shake extends StatefulWidget {
  const Shake({super.key, required this.count, required this.child});

  final int count;
  final Widget child;

  @override
  State<Shake> createState() => _ShakeState();
}

class _ShakeState extends State<Shake> with SingleTickerProviderStateMixin {
  late final _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 360),
  );

  @override
  void didUpdateWidget(Shake old) {
    super.didUpdateWidget(old);
    if (widget.count > old.count && !stillness(context)) {
      _shake.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _shake,
    child: widget.child,
    builder: (context, child) {
      final t = _shake.value;
      return Transform.translate(
        offset: Offset(math.sin(t * math.pi * 6) * 10 * (1 - t), 0),
        child: child,
      );
    },
  );
}

/// A number that counts up to [value].
class CountUp extends StatelessWidget {
  const CountUp(this.value, {super.key, required this.style});

  final int value;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<int>(
    tween: IntTween(begin: stillness(context) ? value : 0, end: value),
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeOutCubic,
    builder: (context, n, _) =>
        // A screen reader hears the number it ends at.
        Text('$n', style: style, semanticsLabel: '$value'),
  );
}

/// Screens slide in over one another, each on its own sheet of paper.
class KPageTransitions extends PageTransitionsBuilder {
  const KPageTransitions();

  /// Apple devices keep their own, which can be swiped back.
  static const theme = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: KPageTransitions(),
      TargetPlatform.windows: KPageTransitions(),
      TargetPlatform.linux: KPageTransitions(),
      TargetPlatform.fuchsia: KPageTransitions(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
    },
  );

  @override
  Duration get transitionDuration => const Duration(milliseconds: 340);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // The pages are see-through: without this the two would show at once.
    final sheet = ColoredBox(color: kt.paper, child: child);
    if (stillness(context)) {
      return FadeTransition(opacity: animation, child: sheet);
    }
    final side = Directionality.of(context) == TextDirection.rtl ? -1.0 : 1.0;
    final enter = animation.drive(CurveTween(curve: Curves.easeOutCubic));
    final leave = secondaryAnimation.drive(
      CurveTween(curve: Curves.easeOutCubic),
    );
    return SlideTransition(
      position: leave.drive(
        Tween(begin: Offset.zero, end: Offset(-0.08 * side, 0)),
      ),
      child: SlideTransition(
        position: enter.drive(
          Tween(begin: Offset(0.14 * side, 0), end: Offset.zero),
        ),
        child: FadeTransition(
          opacity: animation.drive(
            CurveTween(curve: const Interval(0, 0.6, curve: Curves.easeOut)),
          ),
          child: sheet,
        ),
      ),
    );
  }
}
