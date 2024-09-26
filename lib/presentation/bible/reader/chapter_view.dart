import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../package/usfm/usfm.dart';
import '../../../package/usfm_flutter/book_style.dart';
import 'reading_theme_provider.dart';

class ChapterView extends StatelessWidget {
  final String? book;
  final Chapter<LazyParagraph>? chapter;

  const ChapterView({
    super.key,
    required this.book,
    required this.chapter,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingThemeProvider>(
      builder: (innerContext, theme, child) => MediaQuery(
        data: MediaQueryData(
          textScaler: theme.textScaler,
        ),
        child: AnimatedDefaultTextStyle(
          style: Theme.of(innerContext).textTheme.bodyMedium!.copyWith(
                wordSpacing: 0.75,
                height: 1.55,
                fontSize: 16.0,
                fontFamily: theme.fontFamily,
              ),
          duration: Duration(milliseconds: 250),
          child: child!,
        ),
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
                      label: chapter!.number,
                    ),
                  ),
                _ => _Paragraph(paragraph: chapter!.paragraphs[index - 2]),
              };
            },
            childCount: chapter == null ? 1 : chapter!.paragraphs.length + 2,
          ),
        ),
      ),
    );
  }
}

class _Paragraph extends StatelessWidget {
  final usfmTheme = const BookStyleData();

  final LazyParagraph paragraph;

  const _Paragraph({
    super.key,
    required this.paragraph,
  });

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
            style: TextStyle(
              color: Colors.grey[600],
              fontFeatures: const [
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
            const TextSpan(text: ' '),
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


class _BookHeading extends StatelessWidget {
  final String label;

  const _BookHeading({super.key, required this.label});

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

  const _ChapterHeading({super.key, required this.label});

  @override
  Widget build(BuildContext context) => Text(
        label,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontFamily: DefaultTextStyle.of(context).style.fontFamily,
            ),
      );
}
