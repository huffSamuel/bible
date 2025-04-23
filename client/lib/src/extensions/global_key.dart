import 'package:flutter/material.dart';

const _kDuration = Duration(milliseconds: 200);
const _kCurve = Curves.easeIn;

extension GlobalKeyExtension on GlobalKey {
  void ensureContentVisible({
    Duration duration = _kDuration,
    Curve curve = _kCurve,
  }) {
    final context = currentContext;

    if (context == null || !context.mounted) {
      return;
    }

    final renderObject = context.findRenderObject();
    final mediaQuery = MediaQuery.of(context);

    if (!_shouldEnsureVisible(renderObject, mediaQuery)) {
      return;
    }

    Scrollable.ensureVisible(
      context,
      duration: duration,
      curve: curve,
    );
  }

  bool shouldEnsureVisible() {
    final context = currentContext;

    if (context == null || !context.mounted) {
      return false;
    }

    final renderObject = context.findRenderObject();
    final mediaQuery = MediaQuery.of(context);

    return _shouldEnsureVisible(renderObject, mediaQuery);
  }

  bool _shouldEnsureVisible(RenderObject? renderObject, MediaQueryData mq) {
    if (renderObject == null) {
      return true;
    }

    final renderBox = renderObject as RenderBox;
    final yPos = renderBox.localToGlobal(Offset.zero).dy;

    return yPos + renderBox.size.height > mq.size.height;
  }
}
