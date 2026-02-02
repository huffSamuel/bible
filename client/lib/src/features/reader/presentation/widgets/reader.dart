import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:usfm_flutter/usfm_flutter.dart';

import '../../logic/reader_settings.dart';
import '../../logic/reader_text.dart';
import 'element_builder.dart';
import 'style_sheet.dart';

class Reader extends ConsumerStatefulWidget {
  const Reader({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ReaderState();
}

class _ReaderState extends ConsumerState<Reader> {
  // PersistentBottomSheetController? _controller;

  @override
  Widget build(BuildContext context) {

    final readerText = ref.watch(readerTextProvider);
    final readerSettings = ref.watch(readerSettingsProvider);

    if (readerText.hasValue && readerText.value == null) {
      return Container();
    }

    final readerStyle = DefaultTextStyle.of(
      context,
    ).style.merge(readerSettings.textStyle).copyWith(height: 2);

    return DefaultTextStyle(
      style: readerStyle,
      child: Usfm(
        data: readerText.value ?? '',
        onSelectionChanged: (verses) {
          // if (verses.isNotEmpty && _controller == null) {
          //   _controller = Scaffold.of(context.root).showBottomSheet(
          //     (_) => VerseBottomSheet(onDismiss: _controller!.close),
          //     showDragHandle: true,
          //   );
          // } else if (verses.isEmpty) {
          //   // This needs to clear the selection
          //   _controller?.close();
          //   _controller = null;
          // }
        },
        styleSheet: styleSheet(readerSettings.wordsInRed, readerSettings.scale),
        builders: elementBuilders,
      ),
    );
  }
}
