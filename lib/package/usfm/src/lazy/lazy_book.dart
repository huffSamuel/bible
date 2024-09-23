import 'dart:convert';

import '../chapter.dart';
import '../error/errors.dart';
import '../matchers.dart';
import '../span.dart';
import 'lazy_paragraph.dart';

class LazyBook {
  String header = '';
  String id = '';
  List<Chapter<LazyParagraph>> chapters = [];
}

LazyBook parseLazy(String contents) {
  // This should do basically the same thing as parse but not evaluate the verses
  final ls = LineSplitter();

  final book = LazyBook();
  final lines = ls.convert(contents);

  Chapter<LazyParagraph>? currentChapter;
  LazyParagraph? currentParagraph;

  final matchers = [
    ...paragraphMatchers,
    ...subChapterMatchers,
  ];

  for (int i = 0; i < lines.length; ++i) {
    bool isMatched = false;

    for (int j = 0; j < matchers.length && !isMatched; ++j) {
      final match = matchers[j].firstMatch(lines[i].trim());

      if (match == null) {
        continue;
      }

      isMatched = true;

      switch (match[1]) {
        case 'v':
          currentParagraph!.verses.add(match[2]!);
          break;
        case 'p':
          if (currentParagraph != null) {
            currentChapter!.paragraphs.add(currentParagraph);
          }

          currentParagraph = LazyParagraph();
          break;
        case 'q':
          if (currentParagraph != null) {
            currentChapter!.paragraphs.add(currentParagraph);
          }

          currentParagraph = LazyParagraph();
          break;
        case 'c':
          if (currentChapter != null) {
            if (currentParagraph != null) {
              currentChapter.paragraphs.add(currentParagraph);
              currentParagraph = null;
            }
            book.chapters.add(currentChapter);
          }

          currentChapter = Chapter.lazy();
          break;
        case 'b':
          // TODO: Add a blank line to the chapte via style.
          break;
        case 'd':
          currentChapter!.title = match[2]!;
          break;
        case 'mt':
          // TODO: Set main title. groups[2] has the level
          break;
        case 'h':
          book.header = match[2]!;
          break;
        case 'id':
          book.id = match[2]!;
          break;
        case 'toc':
          // match[3] is the level
          // TODO: Set the table of contents properties
          break;

        case 's':
          currentChapter!.sectionHeading = Span(
            match[1]!,
            '',
            children: parseSpans(match[3]!),
          );
          // groups[2] has the level
          // TODO: Section heading
          break;
        default:
          throw UnhandledMarkerError(marker: match[1]!);
      }
    }
  }

  if (currentParagraph != null) {
    currentChapter!.paragraphs.add(currentParagraph);
  }

  if (currentChapter != null) {
    book.chapters.add(currentChapter);
  }

  return book;
}
