import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:usfm/usfm.dart' as usfm;
import 'package:usfm_flutter/usfm_flutter.dart';

import '../data/providers/reader_scale.dart';
import '../data/providers/reader_text.dart';
import '../data/providers/reader_text_style.dart';
import 'reader_app_bar.dart';
import 'reader_navigation_dialog.dart';

class ReaderView extends ConsumerStatefulWidget {
  const ReaderView({super.key});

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

    final readerStyle = DefaultTextStyle.of(context)
        .style
        .merge(readerTextStyle?.textStyle)
        .copyWith(
          height: 2,
        );

    return Container(
      color: Theme.of(context).colorScheme.surface,
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          ReaderAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                left: 8.0,
                right: 8.0,
              ),
              child: DefaultTextStyle(
                style: readerStyle,
                child: _Reader(
                  text: readerText.value,
                  textScale: readerScale,
                ),
              ),
            ),
          ),
          // TODO: Add attribution/copyright
          SliverPadding(
            padding: const EdgeInsets.only(bottom: 24.0),
          ),
        ],
      ),
    );
  }
}

class _Reader extends StatefulWidget {
  final String? text;
  final double textScale;

  const _Reader({super.key, this.text, required this.textScale});

  @override
  State<_Reader> createState() => _ReaderState();
}

class _ReaderState extends State<_Reader> {
  @override
  void initState() {
    if (widget.text == null) {
      _showNavigationDialog();
    }

    super.initState();
  }

  @override
  void didUpdateWidget(covariant _Reader oldWidget) {
    if (widget.text == null && widget.text != oldWidget.text) {
      _showNavigationDialog();
    }

    super.didUpdateWidget(oldWidget);
  }

  void _showNavigationDialog() {
    SchedulerBinding.instance
        .addPostFrameCallback((_) => showReaderNavigationDialog(context));
  }

  @override
  Widget build(BuildContext context) {
    return Usfm(
      data: widget.text ?? '',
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
        textScaler: TextScaler.linear(widget.textScale),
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
                  style: style.copyWith(
                    fontSize: 22,
                    height: 1,
                  ),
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
