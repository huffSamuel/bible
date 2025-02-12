import 'dart:convert';

import 'package:bible/packages/usfm/src/eager/paragraph.dart';

import '../chapter.dart';
import '../matchers.dart';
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

  void nextParagraph(String marker) {
    if (currentParagraph != null) {
      currentChapter!.paragraphs.add(currentParagraph!);
    }

    currentParagraph = LazyParagraph(marker: marker);
  }

  final matchers = [
    ...paragraphMatchers,
    ...subChapterMatchers,
    verseMatcher,
  ];

  for (int i = 0; i < lines.length; ++i) {
    bool isMatched = false;

    for (int j = 0; j < matchers.length && !isMatched; ++j) {
      final match = matchers[j].match(lines[i].trim());

      if (match == null) {
        continue;
      }

      isMatched = true;

      switch (match.marker) {
        case 'c':
          if (currentChapter != null) {
            if (currentParagraph != null) {
              currentChapter.paragraphs.add(currentParagraph!);
              currentParagraph = null;
            }
            book.chapters.add(currentChapter);
          }

          currentChapter = Chapter.lazy()..number = match[2]!;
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
        case 'd':
          nextParagraph(match.marker);
          currentParagraph!.lines.add(match[2]!);
          break;
        case 's':
          nextParagraph(match.marker);
          currentParagraph!.lines.add(match[3]!);
        break;
        case 'nb':
        nextParagraph(match.marker);
        default:
          // TODO: Determine if the else is always 'v',
          // if so, bring to top for optimization
          if (match.type == MatchType.paragraph) {
            nextParagraph(match.marker);
          } else {
            currentParagraph!.lines.add(lines[i].trim());
          }
      }
    }
  }

  if (currentParagraph != null) {
    currentChapter!.paragraphs.add(currentParagraph!);
  }

  if (currentChapter != null) {
    book.chapters.add(currentChapter);
  }

  return book;
}
