import 'package:bible/package/usfm/usfm.dart';
import 'package:bible/package/usfm_flutter/book_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'reading_theme_provider.dart';

class ChapterView extends StatelessWidget {
  final Chapter<LazyParagraph>? chapter;

  const ChapterView({
    super.key,
    required this.chapter,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ReadingThemeProvider>();

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == 0 && chapter == null) {
            return Container();
          }

          if (index == 0) {
            return Align(
              alignment: Alignment.topCenter,
              child: Text(
                'Chapter ${chapter!.number}'.trim(),
                style: Theme.of(context).textTheme.bodyLarge!,
              ),
            );
          }

          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: theme.textScaler,
            ),
            child: AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: 250),
              style: Theme.of(context).textTheme.bodyMedium!,
              child: _Paragraph(
                paragraph: chapter!.paragraphs[index - 1],
              ),
            ),
          );
        },
        childCount: chapter == null ? 1 : chapter!.paragraphs.length + 1,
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
          print('building paragraph $index');
          final paragraph = chapter.paragraphs[index];

          return _Paragraph(paragraph: paragraph);
        },
        childCount: chapter.paragraphs.length,
      ),
    );
  }
}

class _Paragraph extends StatelessWidget {
  final usfmTheme = const BookStyleData();

  final LazyParagraph paragraph;

  const _Paragraph({super.key, required this.paragraph});

  InlineSpan _createSpan(Span s) {
    final t = usfmTheme.forMarker(s.marker);

    return TextSpan(
      text: s.string,
      style: TextStyle(
        color: t?.color,
        decoration: t?.decoration,
      ),
      children: s.children?.map((x) => _createSpan(x)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // var density = VisualDensity.comfortable;

    // if (density == VisualDensity.comfortable) {
    List<Widget> children = [];

    for (int i = 0; i < paragraph.verses.length; ++i) {
      final verse = parseVerse(paragraph.verses[i]);

      children.add(
        Text.rich(
          TextSpan(
            text: '${verse.number}   ',
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w300,
                ),
            children: [
              ...verse.spans.map((v) => _createSpan(v)),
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
    // }

    // List<InlineSpan> spans = [
    //   TextSpan(text: '    '),
    // ];

    // for (int i = 0; i < paragraph.verses.length; ++i) {
    //   spans.add(TextSpan(text: '${paragraph.verses[i].number} '));
    //   spans.addAll(verseParser.parse(paragraph.verses[i]));
    // }

    // return Padding(
    //   padding: const EdgeInsets.all(8.0),
    //   child: Text.rich(
    //     TextSpan(
    //       children: spans,
    //     ),
    //   ),
    // );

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
    // return Padding(
    //   padding: const EdgeInsets.all(8.0),
    //   child: Text.rich(TextSpan(children: spans)),
    // );
  }
}
