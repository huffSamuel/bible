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
          currentParagraph!.lines.add(match[2]!);
          break;
        case 'p':
          if (currentParagraph != null) {
            currentChapter!.paragraphs.add(currentParagraph);
          }

          currentParagraph = LazyParagraph(marker: 'p');
          break;
        case 'q':
          if (currentParagraph != null) {
            currentChapter!.paragraphs.add(currentParagraph);
          }

          currentParagraph = LazyParagraph(
            marker: 'q',
          );
          break;
        case 'c':
          if (currentChapter != null) {
            if (currentParagraph != null) {
              currentChapter.paragraphs.add(currentParagraph);
              currentParagraph = null;
            }
            book.chapters.add(currentChapter);
          }

          currentChapter = Chapter.lazy()..number = match[2]!;
          break;
        case 'b':
          // TODO: Add a blank line to the chapte via style.
          break;
        case 'd':
          if (currentParagraph != null) {
            currentChapter!.paragraphs.add(currentParagraph);
          }

          currentChapter!.paragraphs.add(
            LazyParagraph(marker: 'd')..lines.add(match[2]!),
          );
          currentParagraph = null;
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
          if (currentParagraph != null) {
            currentChapter!.paragraphs.add(currentParagraph);
            currentParagraph = null;
          }
          
          currentChapter!.paragraphs.add(LazyParagraph(marker: 's')..lines.add(match[3]!));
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
