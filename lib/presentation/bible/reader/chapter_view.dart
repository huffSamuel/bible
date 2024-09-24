import '../../../package/usfm/usfm.dart';
import '../../../package/usfm_flutter/book_style.dart';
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
        fontStyle: t?.fontStyle,
      ),
      children: s.children?.map((x) => _createSpan(x)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<InlineSpan> children = [];

    for (int i = 0; i < paragraph.lines.length; ++i) {
      final verse = parseVerse(paragraph.lines[i]);

      if (paragraph.marker == 'p') {
        children.add(
          TextSpan(
            text: '${verse.number} ',
            style: const TextStyle(
              fontFeatures: [
                FontFeature.superscripts(),
              ],
            ),
          ),
        );
      } else {
        children.add(
          TextSpan(
            text: '${verse.number} ',
          ),
        );
      }

      children.add(
        TextSpan(
          children: [
            ...verse.spans.map((v) => _createSpan(v)),
          ],
        ),
      );
    }

    final theme = usfmTheme.forMarker(paragraph.marker);

    var insets = const EdgeInsets.all(8);

    if (theme?.edgeInsets != null) {
      insets = insets + theme!.edgeInsets!;
    }

    return Padding(
      padding: insets,
      child: Text.rich(
        TextSpan(
          children: children,
          style: TextStyle(
            fontStyle: theme?.fontStyle,
          ),
        ),
        textAlign: theme?.textAlign,
      ),
    );
  }
}
