import 'package:bible/src/features/reader/data/reader_font.dart';
import 'package:bible/src/features/reader/data/reader_scale.dart';
import 'package:bible/src/features/reader/presentation/reader_settings_bottom_sheet.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/reader_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:usfm_flutter/usfm_flutter.dart';
import 'package:usfm/usfm.dart' as usfm;

class ReaderView extends ConsumerStatefulWidget {
  @override
  ConsumerState<ReaderView> createState() => _ReaderViewState();
}

class _ReaderViewState extends ConsumerState<ReaderView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => ref.read(readerTextProvider).hasValue;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final readerText = ref.watch(readerTextProvider);
    final readerScale = ref.watch(readerScaleProvider);
    final readerFont = ref.watch(readerFontProvider);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          forceMaterialTransparency: true,
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          snap: true,
          actions: [
            IconButton.filledTonal(
              onPressed: () => showReaderSettingsBottomSheet(context),
              icon: const Icon(
                Icons.text_fields_rounded,
              ),
            ),
            const SizedBox(width: 4.0),
          ],
          floating: true,
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(
              left: 8.0,
              right: 8.0,
            ),
            child: DefaultTextStyle(
              style: DefaultTextStyle.of(context).style.merge(readerFont),
              child: Usfm(
                data: readerText.value ?? '',
                styleSheet: StyleSheet(
                  v: MarkerStyle(
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      color: Colors.grey[500],
                      fontFeatures: [
                        FontFeature.superscripts(),
                      ],
                    ),
                  ),
                  textScaler: TextScaler.linear(readerScale),
                  selectionStyle: {
                    WidgetState.hovered: TextStyle(
                      backgroundColor: Colors.lightBlue[100],
                    ),
                    WidgetState.selected: const TextStyle(
                      decoration: TextDecoration.underline,
                    ),
                  },
                ),
                builders: {
                  'id': NoBuildElementBuilder(),
                  'toc1': NoBuildElementBuilder(),
                  'toc2': NoBuildElementBuilder(),
                  'toc3': NoBuildElementBuilder(),
                  'ide': NoBuildElementBuilder(),
                  'h': NoBuildElementBuilder(),
                  'c': ChapterElementBuilder(),
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class NoBuildElementBuilder extends UsfmElementBuilder {
  @override
  bool build() => false;
}

class ChapterElementBuilder extends UsfmElementBuilder {
  @override
  InlineSpan visitText(
    usfm.Node text,
    BuildContext context,
  ) {
    final style = DefaultTextStyle.of(context).style;

    return WidgetSpan(
      child: Container(
        padding: EdgeInsets.only(top: text.text == '1' ? 0 : 12),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Chapter',
              style: style.copyWith(fontSize: 22),
            ),
            Text(
              text.text!,
              style: style.copyWith(
                fontSize: 28,
                color: const Color.fromARGB(255, 122, 122, 122),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
