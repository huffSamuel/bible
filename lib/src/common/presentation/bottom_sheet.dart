import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BottomSheet extends StatelessWidget {
  final bool isModal;
  final Widget child;

  const BottomSheet({super.key, this.isModal = false, required this.child});

  BoxDecoration get _modalDecoration => const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      );

  BoxDecoration _standardDecoration(BuildContext context) =>
      _modalDecoration.copyWith(
        color: Theme.of(context).bottomSheetTheme.backgroundColor,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -2),
            blurRadius: 4,
            color:
                Theme.of(context).bottomSheetTheme.shadowColor ?? Colors.black,
          )
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: 16,
        left: 12,
        right: 12,
        bottom: 8,
      ),
      decoration: isModal ? _modalDecoration : _standardDecoration(context),
      child: child,
    );
  }
}
