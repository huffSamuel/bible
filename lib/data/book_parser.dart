import 'dart:convert';

import 'package:bible/data/lazy_book.dart';
import 'package:bible/data/matcher.dart';

import 'lazy_chapter.dart';
import 'usfm_parser.dart';

final _id = RegExp(r'^\\id (\w*)(.*)$');
final _header = RegExp(r'^\\h (.*)$');
final _longTableOfContents = RegExp(r'^\\toc1 (.*)$');
final _shortTableOfContents = RegExp(r'^\\toc2 (.*)$');
final _bookAbbreviation = RegExp(r'\\toc3 (.*)');
final _majorTitle = RegExp(r'^\\mt(\d+) (.*)$');
final _chapterNumber = RegExp(r'^\\c (\d+)');
final _normalParagraph = RegExp(r'\\p(.*)');
final _verseNumber = RegExp(r'^\\v (\d+) (.*)$');

enum _MatchType {
  id,
  header,
  longTableOfContents,
  shortTableOfContents,
  bookAbbreviation,
  majorTitle,
  chapterNumber,
  normalParagraph,
  verseNumber,
}

final matchers = [
  Matcher(_MatchType.id, _id),
  Matcher(_MatchType.header, _header),
  Matcher(_MatchType.longTableOfContents, _longTableOfContents),
  Matcher(_MatchType.shortTableOfContents, _shortTableOfContents),
  Matcher(_MatchType.bookAbbreviation, _bookAbbreviation),
  Matcher(_MatchType.majorTitle, _majorTitle),
  Matcher(_MatchType.chapterNumber, _chapterNumber),
  Matcher(_MatchType.normalParagraph, _normalParagraph),
  Matcher(_MatchType.verseNumber, _verseNumber),
];

class _ParsedChapter {
  String? number;
  List<String> lines = [];

  LazyChapter toLazyChapter() {
    return LazyChapter(
      number: number!,
      lines: lines,
    );
  }
}

class _ParsedBook {
  String? id;
  String? header;
  String? longTableOfContents;
  String? shortTableOfContents;
  String? abbreviation;
  String? majorTitle;
  List<_ParsedChapter> chapters = [];

  LazyBook toLazyBook() {
    return LazyBook(
      id: id!,
      header: header!,
      majorTitle: majorTitle!,
      chapters: chapters.map((x) => x.toLazyChapter()).toList(),
    );
  }
}

class BookParser {
  final _ls = const LineSplitter();

  LazyBook parse(String text) {
    final lines = _ls.convert(text);
    final pb = _ParsedBook();
    _ParsedChapter? pc;

    for (int i = 0; i < lines.length; ++i) {
      bool isMatched = false;

      for (int j = 0; j < matchers.length && !isMatched; ++j) {
        final r = matchers[j].match(lines[i]);

        if (r.isMatch) {
          isMatched = true;

          switch (r.matchType) {
            case _MatchType.id:
              pb.id = r.group(1);
              break;
            case _MatchType.header:
              pb.header = r.group(1);
              break;
            case _MatchType.longTableOfContents:
              pb.longTableOfContents = r.group(1);
              break;
            case _MatchType.shortTableOfContents:
              pb.shortTableOfContents = r.group(1);
              break;
            case _MatchType.bookAbbreviation:
              pb.abbreviation = r.group(1);
            case _MatchType.majorTitle:
              pb.majorTitle = r.group(2);
              break;
            case _MatchType.chapterNumber:
              if (pc != null) {
                pb.chapters.add(pc);
              }
              pc = _ParsedChapter()..number = r.group(1);
              break;
            case _MatchType.normalParagraph:
            case _MatchType.verseNumber:
              if (pc == null) {
                throw Error();
              }
              pc.lines.add(lines[i]);
          }
        }
      }

      if (!isMatched) {
        throw Error();
      }
    }

    final lb = pb.toLazyBook();

    return lb;
  }
}
