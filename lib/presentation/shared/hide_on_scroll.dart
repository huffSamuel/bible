import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

const _preferredChildSize = Size.fromHeight(56);

class HideOnScroll extends StatelessWidget {
  final Widget child;
  final ScrollController scrollController;
  final Size preferredChildSize;
  final double speed;

  const HideOnScroll({
    super.key,
    required this.scrollController,
    required this.child,
    this.preferredChildSize = _preferredChildSize,
    this.speed = 0.06,
  });

  @override
  Widget build(BuildContext context) {
    final hidable = HideOnScrollController(
      scrollController: scrollController,
      speed: speed,
    );
    return ValueListenableBuilder<double>(
      valueListenable: hidable.visibilityNotifier,
      builder: (_, factor, __) => Opacity(opacity: factor, child: child),
    );
  }
}

class HideOnScrollController {
  ScrollController scrollController;
  double speed;

  HideOnScrollController({
    required this.scrollController,
    required this.speed,
  }) {
    scrollController.addListener(() => updateVisibility(speed));
  }

  final visibilityNotifier = ValueNotifier<double>(1.0);

  void updateVisibility(double deltaFactor) {
    final position = scrollController.position;

    if (position.userScrollDirection == ScrollDirection.reverse) {
      visibilityNotifier.value =
          (visibilityNotifier.value - deltaFactor).clamp(0, 1);
    } else if (position.userScrollDirection == ScrollDirection.forward) {
      visibilityNotifier.value =
          (visibilityNotifier.value + deltaFactor).clamp(0, 1);
    }
  }

  void close() => visibilityNotifier.dispose();
}
