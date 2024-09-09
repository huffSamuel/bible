import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/book_parser.dart';
import '../../data/lazy_book.dart';
import '../../data/usfm_parser.dart';
import '../../data/verse_parser.dart';
import 'table_of_contents.dart';

class LineParser {
  Future<List<String>> parseSpans() async {
    final file =
        await rootBundle.loadString('assets/eng/02-GENeng-kjv2006.usfm');
    return LineSplitter.split(file).toList();
  }
}

class BiblePage extends StatefulWidget {
  const BiblePage({super.key});

  @override
  State<BiblePage> createState() => _BiblePageState();
}

class _BiblePageState extends State<BiblePage> {
  int _chapterIndex = 0;
  LazyBook? _book = null;
  Chapter? _chapter = null;

  late ScrollController _scrollController;

  void _nextChapter() => _readChapter(_chapterIndex + 1);
  void _previousChapter() => _readChapter(_chapterIndex - 1);

  void _readChapter(int chapterIndex) {
    if (_book == null) {
      return;
    }

    if (chapterIndex < 0 || chapterIndex > _book!.chapters.length - 1) {
      return;
    }

    setState(() {
      _chapterIndex = chapterIndex;
      _chapter = _book!.chapters[chapterIndex].evaluate();
    });

    _scrollController.animateTo(0,
        duration: Duration(milliseconds: 225), curve: Curves.easeInOut);
  }

  @override
  void initState() {
    _scrollController = ScrollController();

    rootBundle.loadString('assets/eng/02-GENeng-kjv2006.usfm').then((text) {
      setState(() {
        _book = BookParser().parse(text);
        _chapter = _book!.chapters[_chapterIndex].evaluate();
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var child = _chapter == null
        ? Container()
        : CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                surfaceTintColor: null,
                snap: true,
                floating: true,
                leading: IconButton(
                  icon: Icon(Icons.menu),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (c) => TableOfContents(),
                      ),
                    );
                  },
                ),
                actions: [
                  IconButton(
                    onPressed: () {
                      print('Trigger bottom sheet for font size/family');
                      // colors
                      // font size
                      // font family
                      // screen brightness
                      // continuous scrolling
                      // margins
                      // spacing
                      // alignment
                      //
                    },
                    icon: Icon(Icons.text_fields_rounded),
                  )
                ],
              ),
              SliverToBoxAdapter(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    _book!.header,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ),
              ChapterView(chapter: _chapter!),
            ],
          );

    return Scaffold(
      body: child,
      bottomNavigationBar: Row(
        children: [
          IconButton(
            icon: Icon(Icons.chevron_left),
            onPressed: _previousChapter,
          ),
          Spacer(),
          IconButton(
            icon: Icon(Icons.chevron_right),
            onPressed: _nextChapter,
          ),
        ],
      ),
    );
  }
}

// body: Stack(
//  children: [
// ListView(
//   controller: _scrollController,
//   children: [
//     if (_book != null)
//       Align(
//         alignment: Alignment.topCenter,
//         child: Text(
//           _book!.header,
//           style: Theme.of(context).textTheme.displaySmall,
//         ),
//       ),
//     if (_chapter != null)
//       Align(
//         alignment: Alignment.topCenter,
//         child: Text(
//           'Chapter ${_chapter!.number}',
//           style: Theme.of(context).textTheme.bodyLarge,
//         ),
//       ),
//     if (_chapter != null)
//       ..._chapter!.paragraphs.map((x) => _Paragraph(
//           key: ValueKey(_book!.id + x.hashCode.toString()),
//           paragraph: x))
//   ],
// ),
//     Align(
//       alignment: Alignment.bottomCenter,
//       child: HideOnScroll(
//         preferredChildSize: Size.fromHeight(72),
//         scrollController: _scrollController,
//         child: AppNavigationBar(),
//       ),
//     ),
//   ],
// ),

class ChapterView extends StatelessWidget {
  final Chapter chapter;

  const ChapterView({
    super.key,
    required this.chapter,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == 0) {
            return Align(
              alignment: Alignment.topCenter,
              child: Text(
                'Chapter ${chapter.number}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            );
          }

          return _Paragraph(
            paragraph: chapter.paragraphs[index - 1],
          );
        },
        childCount: chapter.paragraphs.length + 1,
      ),
    );
  }
}

class ParagraphList extends StatelessWidget {
  final Chapter chapter;

  const ParagraphList({super.key, required this.chapter});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final paragraph = chapter.paragraphs[index];

          return _Paragraph(paragraph: paragraph);
        },
        childCount: chapter.paragraphs.length,
      ),
    );
  }
}

class _Paragraph extends StatelessWidget {
  final Paragraph paragraph;

  const _Paragraph({super.key, required this.paragraph});

  @override
  Widget build(BuildContext context) {
    final verseParser = VerseParser();

    var density = VisualDensity.comfortable;

    if (density == VisualDensity.comfortable) {
      List<Widget> children = [];

      for (int i = 0; i < paragraph.verses.length; ++i) {
        children.add(
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${paragraph.verses[i].number}   ',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                ),
                ...verseParser.parse(paragraph.verses[i])
              ],
            ),
          ),
        );
      }

      return Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      );
    }

    List<InlineSpan> spans = [
      TextSpan(text: '    '),
    ];

    for (int i = 0; i < paragraph.verses.length; ++i) {
      spans.add(TextSpan(text: '${paragraph.verses[i].number} '));
      spans.addAll(verseParser.parse(paragraph.verses[i]));
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text.rich(TextSpan(children: spans)),
    );

// Comfortable
    // return Padding(
    //   padding: const EdgeInsets.all(8.0),
    //   child: Column(
    //     children: paragraph.verses
    //         .map((x) => Text.rich(VerseSpan(
    //               verse: x,
    //               verseNumberStyle: Theme.of(context).textTheme.labelSmall!,
    //             )))
    //         .toList(),
    //   ),
    // );

// Compact
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text.rich(TextSpan(children: spans)),
    );
  }
}
