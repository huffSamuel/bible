import 'dart:async';

import 'package:bible/src/extensions/build_context_extension.dart';
import 'package:bible/src/features/reader/presentation/footnote_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:usfm/usfm.dart' as usfm;
import 'package:usfm_flutter/usfm_flutter.dart';

import '../../../common/ioc.dart';
import '../../reading_streak/data/current_streak.dart';
import '../../settings/data/settings_service.dart';
import '../data/providers/reader_scale.dart';
import '../data/providers/reader_text.dart';
import '../data/providers/reader_text_style.dart';
import 'reader_app_bar.dart';
import 'reader_navigation_dialog.dart';

class ReaderView extends ConsumerStatefulWidget {
  final ScrollController? scrollController;

  const ReaderView({
    super.key,
    this.scrollController,
  });

  @override
  ConsumerState<ReaderView> createState() => _ReaderViewState();
}

class _ReaderViewState extends ConsumerState<ReaderView>
    with AutomaticKeepAliveClientMixin {
  late final ScrollController _scrollController;
  ProviderSubscription<AsyncValue<UsfmDocument?>>? _readerTextSubscription;

  @override
  bool get wantKeepAlive => ref.read(readerTextProvider).hasValue;

  @override
  void initState() {
    _readerTextSubscription = ref.listenManual(
      readerTextProvider,
      _onReaderTextChanged,
    );

    _scrollController = widget.scrollController ?? ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(currentStreakProvider.notifier).interact();
    });

    super.initState();
  }

  @override
  dispose() {
    _readerTextSubscription?.close();

    super.dispose();
  }

  void _onReaderTextChanged(
      AsyncValue<UsfmDocument?>? _, AsyncValue<UsfmDocument?>? __) {
    _scrollController.animateTo(
      0,
      duration: Duration(milliseconds: 125),
      curve: Curves.easeOut,
    );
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
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            scrollbars: false,
          ),
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              const ReaderAppBar(
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                sliver: DefaultTextStyle(
                  style: readerStyle,
                  child: _Reader(
                    textScale: readerScale,
                    document: readerText.value,
                  ),
                ),
              )
            ],
          ),
        )
        // child: NestedScrollView(
        //   controller: _scrollController,
        //   floatHeaderSlivers: true,
        //   headerSliverBuilder: (context, _) => [
        //     ReaderAppBar(),
        //   ],
        //   body: Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 8.0),
        //     child: DefaultTextStyle(
        //       style: readerStyle,
        //       child: _Reader(
        //         document: readerText.value,
        //         textScale: readerScale,
        //       ),
        //     ),
        //   ),
        // ),
        // child: CustomScrollView(
        //   controller: _scrollController,
        //   slivers: [
        //     ReaderAppBar(),
        //     SliverToBoxAdapter(
        //       child: Padding(
        //         padding: EdgeInsets.only(
        //           left: 8.0,
        //           right: 8.0,
        //         ),
        //         child: DefaultTextStyle(
        //           style: readerStyle,
        //           child: _Reader(
        //             text: readerText.value,
        //             textScale: readerScale,
        //           ),
        //         ),
        //       ),
        //     ),
        //     // TODO: Add attribution/copyright
        //     SliverPadding(
        //       padding: const EdgeInsets.only(bottom: 24.0),
        //       sliver: SliverToBoxAdapter(child: _TextAttribution()),
        //     ),
        //   ],
        // ),
        );
  }
}

class _TextAttribution extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('Lorem ipsum dolor sit amet');
  }
}

class _Reader extends StatefulWidget {
  final FutureOr<UsfmDocument>? document;
  final double textScale;

  const _Reader({
    this.document,
    required this.textScale,
  });

  @override
  State<_Reader> createState() => _ReaderState();
}

class _ReaderState extends State<_Reader> {
  final _service = ioc<SettingsService>();
  PersistentBottomSheetController? _controller;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _service.get(Settings.redLetters).enabled$,
      builder: (context, snapshot) => SliverUsfmView(
        loadingBuilder: (_) => const SizedBox(),
        document: widget.document,
        onFootnoteTapped: (footnote) {
          _controller = Scaffold.of(context.root).showBottomSheet(
            (_) => FootnoteBottomSheet(
              onDismiss: _controller!.close,
              footnote: footnote,
            ),
          );
        },
        footnoteBuilder: (context, footnote) => CircleAvatar(
          radius: 10,
          backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
          child: Text(footnote.caller, style: TextStyle(fontSize: 10)),
        ),
        styleSheet: StyleSheet(
          wj: MarkerStyle(
            style: TextStyle(
              color: snapshot.hasData && snapshot.data == true
                  ? Color.fromARGB(255, 210, 56, 45)
                  : null,
            ),
          ),
          h: MarkerStyle(
            textAlign: TextAlign.center,
            padding: EdgeInsets.only(top: 24.0),
            style: TextStyle(
              fontWeight: FontWeight.w900,
              color: Colors.grey[500],
              height: .5,
            ),
          ),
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
            WidgetState.selected: const TextStyle(
              decoration: TextDecoration.underline,
            ),
          },
        ),
        elementBuilders: {
          'id': NoBuildElementBuilder(),
          'mt1': NoBuildElementBuilder(),
          'toc1': NoBuildElementBuilder(),
          'toc2': NoBuildElementBuilder(),
          'toc3': NoBuildElementBuilder(),
          'ide': NoBuildElementBuilder(),
          // 'h': HeaderElementBuilder(),
          'c': ChapterElementBuilder(),
        },
      ),
    );
  }
}

class NoBuildElementBuilder extends UsfmElementWidgetBuilder {
  @override
  bool build() => false;
}

class ChapterElementBuilder extends UsfmElementWidgetBuilder {
  @override
  InlineSpan visitText(
    BuildContext context,
    usfm.Node text,
  ) {
    final style = DefaultTextStyle.of(context).style;

    return WidgetSpan(
      child: GestureDetector(
        onTap: () => showReaderNavigationDialog(context),
        child: Padding(
          padding: const EdgeInsets.only(
            top: 4.0,
            bottom: 22.0,
          ),
          child: Center(
            child: Text(
              text.text!,
              style: style.copyWith(
                fontSize: 42,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
