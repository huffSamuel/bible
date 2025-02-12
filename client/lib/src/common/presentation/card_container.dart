import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final List<Widget> children;

  const CardContainer({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ListView(
        children: children,
      ),
    );
  }
}
