import 'package:bible/src/features/reader/presentation/reader_navigation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:usfm/usfm.dart' as usfm;
import 'package:usfm_flutter/usfm_flutter.dart';

import '../data/providers/reader_scale.dart';
import '../data/providers/reader_text.dart';
import '../data/providers/reader_text_style.dart';
import 'reader_settings_bottom_sheet.dart';

class ReaderView extends ConsumerStatefulWidget {
  @override
  ConsumerState<ReaderView> createState() => _ReaderViewState();
}

class _ReaderViewState extends ConsumerState<ReaderView>
    with AutomaticKeepAliveClientMixin {
  final _scrollController = ScrollController();
  ProviderSubscription<AsyncValue<String?>>? _readerTextSubscription;

  @override
  bool get wantKeepAlive => ref.read(readerTextProvider).hasValue;

  @override
  void initState() {
    _readerTextSubscription =
        ref.listenManual(readerTextProvider, _onReaderTextChanged);

    super.initState();
  }

  @override
  dispose() {
    _readerTextSubscription?.close();

    super.dispose();
  }

  void _onReaderTextChanged(AsyncValue<String?>? _, AsyncValue<String?>? __) {
    _scrollController.animateTo(0,
        duration: Duration(milliseconds: 125), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final readerText = ref.watch(readerTextProvider);
    final readerScale = ref.watch(readerScaleProvider);
    final readerTextStyle = ref.watch(readerTextStyleProvider);

    final readerStyle =
        DefaultTextStyle.of(context).style.merge(readerTextStyle?.textStyle);

    return CustomScrollView(
      controller: _scrollController,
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
              style: readerStyle,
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
        // TODO: Add attribution/copyright
        SliverPadding(
          padding: const EdgeInsets.only(bottom: 24.0),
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
        child: GestureDetector(
          onTap: () => showReaderNavigationDialog(context),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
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
        ),
      ),
    );
  }
}
