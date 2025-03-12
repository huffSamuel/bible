import 'package:flutter/material.dart';

class BottomSheetHost extends StatelessWidget {
  final Widget child;

  const BottomSheetHost({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
    );
  }
}
