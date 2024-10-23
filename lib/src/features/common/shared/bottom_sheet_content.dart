import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

// TODO: Separate standard bottom sheet from modal bottom sheet
class BottomSheetContent extends StatelessWidget {
  final Widget child;

  const BottomSheetContent({super.key, required this.child});

  BoxDecoration get _decoration =>  BoxDecoration(
    color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Colors.grey,
          ),
          left: BorderSide(color: Colors.grey),
          right: BorderSide(color: Colors.grey),
        ),
        // boxShadow: [
        //   BoxShadow(
        //     offset: Offset(2, -2),
        //     blurRadius: 4,
        //     color: Colors.grey[300]!
        //   ),
        // ],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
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
