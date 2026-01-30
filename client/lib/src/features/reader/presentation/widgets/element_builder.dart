import 'package:flutter/material.dart' show InlineSpan, BuildContext, EdgeInsets, DefaultTextStyle, Text, Center, Padding, GestureDetector, WidgetSpan;
import 'package:usfm/usfm.dart' as usfm;
import 'package:usfm_flutter/usfm_flutter.dart';

final elementBuilders = {
  'id': _NoBuildElementBuilder(),
  'mt1': _NoBuildElementBuilder(),
  'toc1': _NoBuildElementBuilder(),
  'toc2': _NoBuildElementBuilder(),
  'toc3': _NoBuildElementBuilder(),
  'ide': _NoBuildElementBuilder(),
  // 'h': HeaderElementBuilder(),
  'c': _ChapterElementBuilder(),
};

class _NoBuildElementBuilder extends UsfmElementBuilder {
  @override
  bool build() => false;
}

class _ChapterElementBuilder extends UsfmElementBuilder {
  @override
  InlineSpan visitText(usfm.Node text, BuildContext context) {
    final style = DefaultTextStyle.of(context).style;

    return WidgetSpan(
      child: GestureDetector(
        // onTap: () => showReaderNavigationDialog(context),
        child: Padding(
          padding: const EdgeInsets.only(top: 4.0, bottom: 22.0),
          child: Center(
            child: Text(
              text.text!,
              style: style.copyWith(fontSize: 42, height: 1),
            ),
          ),
        ),
      ),
    );
  }
}
