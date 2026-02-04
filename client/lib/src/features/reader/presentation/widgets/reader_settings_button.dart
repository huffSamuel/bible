import 'package:flutter/material.dart';

import '../../../../core/extensions/build_context_extension.dart';
import 'reader_settings_bottom_sheet.dart';

class ReaderSettingsButton extends StatelessWidget {
  const ReaderSettingsButton({super.key});

  void _onPressed(BuildContext context) {
    showModalBottomSheet(
      context: context.root,
      showDragHandle: true,
      builder: (_) => ReaderSettingsBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: () => _onPressed(context),
      icon: const Icon(Icons.text_fields_rounded),
    );
  }
}
