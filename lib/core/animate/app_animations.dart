import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppAnimations {
  AppAnimations._();

  static Widget animateItem(Widget child, int index, {bool withScale = false}) {
    final animated = child
        .animate(delay: (index * 55).ms)
        .fadeIn(duration: 320.ms, curve: Curves.easeOut)
        .slideY(
          begin: 0.12,
          end: 0,
          duration: 340.ms,
          curve: Curves.easeOutCubic,
        );

    if (!withScale) return animated;

    return animated.scale(
      begin: const Offset(0.92, 0.92),
      end: const Offset(1, 1),
      duration: 360.ms,
      curve: Curves.easeOutBack,
    );
  }

  static Widget loginFormItem(Widget child, int index) {
    return child
        .animate(delay: (index * 65).ms)
        .fadeIn(duration: 320.ms, curve: Curves.easeOut)
        .slideY(
          begin: 0.14,
          end: 0,
          duration: 360.ms,
          curve: Curves.easeOutCubic,
        );
  }

  static Widget submitSwitcher({
    required bool isLoading,
    required Widget loadingWidget,
    required Widget child,
  }) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (widget, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.92, end: 1.0).animate(animation),
          child: widget,
        ),
      ),
      child: isLoading
          ? KeyedSubtree(key: const ValueKey('loading'), child: loadingWidget)
          : KeyedSubtree(key: const ValueKey('content'), child: child),
    );
  }

  static Widget shakeError(Widget child, {required int triggerKey}) {
    if (triggerKey == 0) return child;
    return child
        .animate(key: ValueKey('shake_$triggerKey'))
        .shake(hz: 4, duration: 350.ms, offset: const Offset(8, 0));
  }
}