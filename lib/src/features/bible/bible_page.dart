import 'package:bible/src/common/common/reading_state_provider.dart';
import 'package:bible/src/common/common/reading_theme_provider.dart';
import 'package:bible/src/common/common/selection_provider.dart';
import 'package:bible/src/common/common/shared/separated_row.dart';
import 'package:bible/src/features/bible/reader/options/reader_bottom_sheet.dart';
import 'package:bible/src/features/bible/routes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../packages/usfm/src/chapter.dart';
import '../../../../packages/usfm/src/lazy/lazy_paragraph.dart';
import '../../../../packages/usfm/src/span.dart';
import '../../../../packages/usfm/src/verse.dart';
import '../../../../packages/usfm_flutter/book_style.dart';

const _fadeInDuration = Duration(milliseconds: 275);

class BiblePage extends StatefulWidget {
  const BiblePage({super.key});

  @override
  State<BiblePage> createState() => _BiblePageState();
}

class _BiblePageState extends State<BiblePage> {
  late final ScrollController _scrollController;
  late final ReadingStateProvider _readingState;

  final _duration = const Duration(milliseconds: 275);

  bool _expanded = true;
  String? _header;

  @override
  void initState() {
    _scrollController = ScrollController();
    _readingState = context.read<ReadingStateProvider>();

    _readingState.addListener(_onReadingStateChanged);

    super.initState();
  }

  @override
  void deactivate() {
    _scrollController.dispose();
    _readingState.removeListener(_onReadingStateChanged);

    super.deactivate();
  }

  void _onReadingStateChanged() {
    if (_header != _readingState.header) {
      _scrollToTop();
    }
  }

  void _scrollToTop() => _scrollController.animateTo(
        0,
        duration: _duration,
        curve: Curves.easeInOut,
      );

  bool _onNotification(UserScrollNotification not) {
    if (not.direction == ScrollDirection.reverse && _expanded) {
      setState(() {
        _expanded = false;
      });
    } else if (not.direction == ScrollDirection.forward && !_expanded) {
      setState(() {
        _expanded = true;
      });
    }

    return true;
  }

  double get _bottomContainerHeight => _expanded ? 112 : kToolbarHeight;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<UserScrollNotification>(
      onNotification: _onNotification,
      child: Consumer<ReadingThemeProvider>(
        builder: (innerContext, themeProvider, child) => Theme(
          data: ThemeData.from(
            colorScheme: themeProvider.colorScheme,
          ),
          child: Scaffold(
            body: Stack(
              children: [
                AnimatedReaderTheme(
                  child: CustomScrollView(
                    controller: _scrollController,
                    slivers: [
                      _ReaderAppBar(
                        showBottomSheet: () => showModalBottomSheet(
                          context: context,
                          builder: (context) => const ReaderBottomSheet(),
                        ),
                      ),
                      // TODO: It's possible to put the paragraphs (and headings) here instead
                      // of in the ReaderChapterView. This would facilitate a "scrollToIndex" method
                      // that could scroll to the paragraph that contains the target verse,
                      // then scroll to the specific verse index within that paragraph.
                      const _ReaderChapterView(),
                      SliverToBoxAdapter(child: SizedBox(height: 125))
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: _ReaderBottomBar(
                    scrollController: _scrollController,
                    duration: _duration,
                    expanded: _expanded,
                    height: _bottomContainerHeight,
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

class _ReaderBottomBar extends StatelessWidget {
  final ScrollController scrollController;
  final Duration duration;
  final bool expanded;
  final double height;

  const _ReaderBottomBar({
    required this.scrollController,
    required this.duration,
    required this.expanded,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      decoration: BoxDecoration(
        color: Theme.of(context).canvasColor,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).focusColor,
            width: 2,
          ),
        ),
      ),
      duration: duration,
      height: height + MediaQuery.of(context).viewPadding.bottom,
      child: Column(
        children: [
          const SizedBox(height: 4.0),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8.0,
            ),
            child: ReadingControlsView(
              duration: duration,
              expanded: expanded,
              onScrollToTop: () => {
                scrollController.animateTo(
                  0,
                  duration: duration,
                  curve: Curves.decelerate,
                ),
              },
            ),
          ),
          // AnimatedContainer(
          //   height: _expanded ? 58 : 0,
          //   duration: _duration,
          //   child: MyBottomNavigationBar(),
          // ),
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
      actions: [
        IconButton.filledTonal(
          onPressed: showBottomSheet,
          icon: const Icon(
            Icons.text_fields_rounded,
          ),
        ),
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
        opacity: state.chapters == null ? 0 : 1,
        curve: Curves.easeIn,
        duration: _fadeInDuration,
        sliver: ChapterView(
          book: state.header ?? '',
          chapter: state.chapters?[state.chapterIndex],
          chapterIndex: _chapterIndex(state.chapterIndex),
        ),
      ),
    );
  }
}

class ReadingControlsView extends StatelessWidget {
  final bool expanded;
  final Duration duration;
  final VoidCallback onScrollToTop;

  const ReadingControlsView({
    super.key,
    required this.expanded,
    required this.duration,
    required this.onScrollToTop,
  });

  String _location(ReadingStateProvider p) {
    if (p.header == null) {
      return '';
    }

    return '${p.header} ${p.chapterIndex + 1}';
  }

  VoidCallback? _next(ReadingStateProvider s) {
    return s.chapterIndex < ((s.chapters?.length ?? 0) - 1)
        ? () {
            onScrollToTop();
            s.nextChapter();
          }
        : null;
  }

  VoidCallback? _previous(ReadingStateProvider s) {
    return s.chapterIndex > 0
        ? () {
            onScrollToTop();
            s.previousChapter();
          }
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<ReadingStateProvider>(
      builder: (innerContext, state, _) => SeparatedBuilder(
        builder: (context, children) => Row(
          children: children,
        ),
        separatorBuilder: (_) => SizedBox(width: expanded ? 8 : 0),
        children: [
          Expanded(
            child: TextButton(
              child: Text(
                _location(state),
                style: theme.textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 18.0,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              onPressed: () => Navigator.of(context).pushNamed(
                BibleRoutes.tableOfContents,
              ),
            ),
          ),
          AnimatedOpacity(
            duration: duration,
            opacity: expanded ? 1 : 0,
            child: AnimatedContainer(
              width: expanded ? 42 : 0,
              duration: duration,
              child: IconButton(
                icon: const Icon(
                  Icons.chevron_left_rounded,
                ),
                onPressed: _previous(state),
              ),
            ),
          ),
          AnimatedOpacity(
            duration: duration,
            opacity: expanded ? 1 : 0,
            child: AnimatedContainer(
              width: expanded ? 42 : 0,
              duration: duration,
              child: IconButton(
                icon: const Icon(
                  Icons.chevron_right_rounded,
                ),
                onPressed: _next(state),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChapterView extends StatelessWidget {
  final String? book;
  final String? chapterIndex;
  final Chapter<LazyParagraph>? chapter;

  const ChapterView({
    super.key,
    required this.book,
    required this.chapter,
    required this.chapterIndex,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedReaderTheme(
      child: Provider(
        create: (context) => SelectionProvider(
          context,
          context.read<ReadingStateProvider>(),
        ),
        child: SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (chapter == null) {
                  return Container();
                }

                return switch (index) {
                  0 => Center(
                      child: _BookHeading(
                        label: book ?? '',
                      ),
                    ),
                  1 => Center(
                      child: _ChapterHeading(
                        label: chapterIndex ?? '',
                      ),
                    ),
                  _ => _Paragraph(paragraph: chapter!.paragraphs[index - 2]),
                };
              },
              childCount: chapter == null ? 1 : chapter!.paragraphs.length + 2,
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedReaderTheme extends StatelessWidget {
  final Widget child;

  const AnimatedReaderTheme({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingThemeProvider>(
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

class _ParagraphState extends State<_Paragraph> {
  final usfmTheme = const BookStyleData();
  final _recognizers = <GestureRecognizer>[];
  late final List<GlobalKey> keys;

  @override
  dispose() {
    for (var i = 0; i < _recognizers.length; ++i) {
      _recognizers[i].dispose();
    }

    super.dispose();
  }

  SelectionProvider get _selectionProvider => context.read<SelectionProvider>();

  void _toggle(String verseNumber) {
    HapticFeedback.mediumImpact();

    if (_selectionProvider.toggle(verseNumber)) {
      setState(() {});
    }
  }

  InlineSpan _createVerseSpan(Line line) {
    final recognizer = TapGestureRecognizer()
      ..onTap = (() => _toggle(line.verseNumber!));

    _recognizers.add(recognizer);

    TextStyle style = TextStyle();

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
          // key: keys[i],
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

    var w = Padding(
      padding: insets,
      child: Text.rich(
        TextSpan(
          children: chunks,
          style: TextStyle(
            color: t?.color,
            decoration: t?.decoration,
            fontStyle: t?.fontStyle,
            fontWeight: t?.fontWeight,
          ),
        ),
        // textAlign: t?.textAlign,
      ),
    );

    return w;
  }
}

class _BookHeading extends StatelessWidget {
  final String label;

  const _BookHeading({required this.label});

  @override
  Widget build(BuildContext context) => Text(
        label.trim(),
        style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontFamily: DefaultTextStyle.of(context).style.fontFamily,
              color: const Color.fromARGB(255, 104, 103, 103),
              fontWeight: FontWeight.w600,
            ),
      );
}

class _ChapterHeading extends StatelessWidget {
  final String label;

  const _ChapterHeading({required this.label});

  @override
  Widget build(BuildContext context) => Text(
        label,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontFamily: DefaultTextStyle.of(context).style.fontFamily,
            ),
      );
}
