import 'package:flutter/material.dart';

class ReaderSettingsButton extends StatelessWidget {
  const ReaderSettingsButton({super.key});

  void _onPressed() {
    // Show reader settings bottom sheet
  }

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: _onPressed,
      icon: const Icon(Icons.text_fields_rounded),
    );
  }
}
