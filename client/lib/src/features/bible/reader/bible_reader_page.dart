import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../packages/usfm/src/chapter.dart';
import '../../../../packages/usfm/src/lazy/lazy_paragraph.dart';
import '../../../../packages/usfm/src/span.dart';
import '../../../../packages/usfm/src/verse.dart';
import '../../../../packages/usfm_flutter/book_style.dart';
import '../../../common/common/selection_provider.dart';
import '../../../extensions/build_context_extension.dart';
import '../../select_book_chapter/presentation/select_book_chapter.dart';
import '../../select_version/presentation/select_translation_button.dart';
import 'data/reader_settings_provider.dart';
import 'data/reader_state_provider.dart';
import 'options/reader_bottom_sheet.dart';

const _fadeInDuration = Duration(milliseconds: 275);

class BibleReaderPage extends StatefulWidget {
  final ScrollController controller;

  const BibleReaderPage({
    super.key,
    required this.controller,
  });

  @override
  State<BibleReaderPage> createState() => _BibleReaderPageState();
}

Map<String, GlobalKey> _verseKeys = {};


class _BibleReaderPageState extends State<BibleReaderPage>
    with AutomaticKeepAliveClientMixin {
  late final ReadingStateProvider _readingState;

  final _duration = const Duration(milliseconds: 275);

  String? _header;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    _verseKeys.clear();
    _readingState = context.read<ReadingStateProvider>();

    _readingState.addListener(_onReadingStateChanged);

    super.initState();
  }

  @override
  void deactivate() {
    _readingState.removeListener(_onReadingStateChanged);

    super.deactivate();
  }

  void _onReadingStateChanged() {
    if (_header != _readingState.book!.header) {
      _scrollToTop();
    }

    if (_readingState.verseIndex != null) {
      final verseKey = _verseKeys[_readingState.verseIndex.toString()];
      Scrollable.ensureVisible(verseKey!.currentContext!);
    }
  }

  void _scrollToTop() => widget.controller.animateTo(
        0,
        duration: _duration,
        curve: Curves.easeInOut,
      );

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return AnimatedReaderTheme(
      child: CustomScrollView(
        controller: widget.controller,
        slivers: [
          _ReaderAppBar(
            showBottomSheet: () => showModalBottomSheet(
              context: context,
              builder: (context) => const ReaderBottomSheet(),
              useRootNavigator: true,
            ),
          ),
          // TODO: It's possible to put the paragraphs (and headings) here instead
          // of in the ReaderChapterView. This would facilitate a "scrollToIndex" method
          // that could scroll to the paragraph that contains the target verse,
          // then scroll to the specific verse index within that paragraph.
          const _ReaderChapterView(),
          SliverToBoxAdapter(
            child: Consumer<SelectionProvider>(
              builder: (innerContext, state, child) => AnimatedSize(
                duration: Duration(milliseconds: 225),
                child: SizedBox(height: state.anySelected ? 125 : 0),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _ReaderAppBar extends StatelessWidget {
  final VoidCallback showBottomSheet;

  const _ReaderAppBar({required this.showBottomSheet});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      forceMaterialTransparency: true,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      snap: true,
      actions: [
        IconButton.filledTonal(
          onPressed: showBottomSheet,
          icon: const Icon(
            Icons.text_fields_rounded,
          ),
        ),
        const SizedBox(width: 4.0),
        SelectTranslationButton(),
        const SizedBox(width: 4.0),
      ],
      floating: true,
    );
  }
}

class _ReaderChapterView extends StatelessWidget {
  const _ReaderChapterView();

  String _chapterIndex(int? index) {
    if (index == null) {
      return '';
    }

    return (index + 1).toString();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingStateProvider>(
      builder: (innerContext, state, _) => SliverAnimatedOpacity(
        opacity: state.book?.chapters == null ? 0 : 1,
        curve: Curves.easeIn,
        duration: _fadeInDuration,
        sliver: state.chapterIndex == null
            ? SliverToBoxAdapter()
            : SliverToBoxAdapter(
                child: ChapterView(
                  book: state.book!.header,
                  chapter: state.book!.chapters[state.chapterIndex!],
                  chapterIndex: _chapterIndex(state.chapterIndex),
                ),
              ),
      ),
    );
  }
}

class ChapterView extends StatelessWidget {
  final String book;
  final String chapterIndex;
  final Chapter<LazyParagraph> chapter;

  const ChapterView({
    super.key,
    required this.book,
    required this.chapterIndex,
    required this.chapter,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: ListView(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        children: [
          Center(
            child: _BookHeading(
              label: '$book $chapterIndex',
            ),
          ),
          ...chapter.paragraphs.map((p) => _Paragraph(paragraph: p)),
        ],
      ),
    );
  }
}

class SliverChapterView extends StatelessWidget {
  final String book;
  final String chapterIndex;
  final Chapter<LazyParagraph> chapter;

  const SliverChapterView({
    super.key,
    required this.book,
    required this.chapter,
    required this.chapterIndex,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return switch (index) {
              0 => Center(
                  child: _BookHeading(
                    label: '$book $chapterIndex',
                  ),
                ),
              //  => Center(
              //     child: _ChapterHeading(
              //       label: chapterIndex ?? '',
              //     ),
              //   ),
              _ => _Paragraph(paragraph: chapter.paragraphs[index - 1]),
            };
          },
          childCount: chapter.paragraphs.length + 1,
        ),
      ),
    );
  }
}

class AnimatedReaderTheme extends StatelessWidget {
  final Widget child;

  const AnimatedReaderTheme({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ReaderSettingsProvider>(
      builder: (innerContext, theme, child) => MediaQuery(
        data: MediaQuery.of(innerContext).copyWith(
          textScaler: TextScaler.linear(theme.scale),
        ),
        child: AnimatedDefaultTextStyle(
          style: theme.textTheme.merge(
            Theme.of(innerContext).textTheme.bodyMedium!,
          ),
          duration: Duration(milliseconds: 250),
          child: child!,
        ),
      ),
      child: child,
    );
  }
}

class _Paragraph extends StatefulWidget {
  final LazyParagraph paragraph;

  const _Paragraph({
    required this.paragraph,
  });

  @override
  State<_Paragraph> createState() => _ParagraphState();
}

Map<String, GlobalKey> _keys = {};

void registerVerse(String index, GlobalKey key) {
  _keys[index] = key;
  _verseKeys[index] = key;
}

class _ParagraphState extends State<_Paragraph> {
  final usfmTheme = const BookStyleData();
  final _recognizers = <GestureRecognizer>[];

  @override
  dispose() {
    for (var i = 0; i < _recognizers.length; ++i) {
      _recognizers[i].dispose();
    }

    super.dispose();
  }

  SelectionProvider get _selectionProvider => context.read<SelectionProvider>();

  void _toggle(String verseNumber, GlobalKey key) {
    HapticFeedback.mediumImpact();

    // TODO: Ensure the verse is visible. That means if it is within ~125dp
    // of the bottom of the scrollable we need to scroll up.

    if (_selectionProvider.toggle(verseNumber)) {
      setState(() {});
    }
  }

  InlineSpan _createVerseSpan(Line line) {
    var key = GlobalKey();

    final recognizer = TapGestureRecognizer()
      ..onTap = (() => _toggle(line.verseNumber!, key));

    _recognizers.add(recognizer);
    registerVerse(line.verseNumber!, key);

    TextStyle style =
        TextStyle(fontSize: context.textTheme.bodyMedium!.fontSize);

    if (_selectionProvider.isSelected(line.verseNumber!)) {
      style = style.copyWith(
        decoration: TextDecoration.underline,
        decorationStyle: TextDecorationStyle.dotted,
        decorationThickness: 1.5,
      );
    }

    final childSpans = [
      ...line.spans.map((v) => _createSpan(
            v,
            recognizer: recognizer,
          )),
      const TextSpan(text: ' '),
    ];

    final span = TextSpan(
      style: style,
      children: [
        WidgetSpan(
            child: SizedBox.fromSize(
          size: Size.zero,
          key: key,
        )),
        TextSpan(
          text: '${line.verseNumber} ',
          style: TextStyle(
            color: Colors.grey[600],
            fontFeatures: [
              FontFeature.superscripts(),
            ],
          ),
        ),
        ...childSpans,
      ],
      recognizer: recognizer,
    );

    return span;
  }

  InlineSpan _createSpan(Span s, {GestureRecognizer? recognizer}) {
    final t = usfmTheme.forMarker(s.marker);

    return TextSpan(
      text: s.string,
      style: TextStyle(
        color: t?.color,
        decoration: t?.decoration,
        fontStyle: t?.fontStyle,
        fontWeight: t?.fontWeight,
        fontSize: t?.fontSize,
      ),
      children: s.children
          ?.map((x) => _createSpan(
                x,
                recognizer: recognizer,
              ))
          .toList(),
      recognizer: recognizer,
    );
  }

  @override
  Widget build(BuildContext context) {
    List<InlineSpan> chunks = [];

    for (int i = 0; i < widget.paragraph.lines.length; ++i) {
      final line = parseLine(widget.paragraph.lines[i]);

      if (line.verseNumber != null) {
        chunks.add(_createVerseSpan(line));
      } else {
        chunks.add(
          TextSpan(
            children: [
              ...line.spans.map((v) => _createSpan(v)),
              const TextSpan(text: ' '),
            ],
          ),
        );
      }
    }

    final t = usfmTheme.forMarker(widget.paragraph.marker);

    var insets = const EdgeInsets.all(8);

    if (t?.edgeInsets != null) {
      insets = insets + t!.edgeInsets!;
    }

    Widget w = Padding(
      padding: insets,
      child: Text.rich(
        TextSpan(
          children: chunks,
          style: TextStyle(
              color: t?.color,
              decoration: t?.decoration,
              fontStyle: t?.fontStyle,
              fontWeight: t?.fontWeight,
              fontSize: t?.fontSize),
        ),
        textAlign: t?.textAlign,
      ),
    );

    // if (t?.textAlign == TextAlign.center) {
    //   w = Center(child: w);
    // }

    return w;
  }
}

class _BookHeading extends StatelessWidget {
  final String label;

  const _BookHeading({required this.label});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => showTableOfContents(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Text(
            label.trim().toUpperCase(),
            style: context.textTheme.titleLarge!.copyWith(
                fontFamily: DefaultTextStyle.of(context).style.fontFamily,
                color: Theme.of(context).colorScheme.inverseSurface,
                fontWeight: FontWeight.w400,
                letterSpacing: -1.5,
                fontSize: 26.0),
          ),
        ),
      );
}
