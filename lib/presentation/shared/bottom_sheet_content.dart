import 'package:flutter/widgets.dart';

class BottomSheetContent extends StatelessWidget {
  final Widget child;

  const BottomSheetContent({super.key, required this.child});

  BoxDecoration get _decoration => const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: 16.0,
        left: 12,
        right: 12,
        bottom: 8.0,
      ),
      decoration: _decoration,
      child: child,
    );
  }
}
