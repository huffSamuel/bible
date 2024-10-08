import 'package:string_scanner/string_scanner.dart';

import 'error/unhandled_marker_error.dart';
import 'error/unmatched_text_error.dart';
import 'footnote.dart';
import 'matchers.dart';
import 'span.dart';

class Verse {
  final String number;
  final List<Span> spans;
  final Span? footnote;

  Verse(
    this.number, {
    required this.spans,
    this.footnote,
  });

  @override
  String toString() {
    return spans.map((x) => x.toString()).join('');
  }
}

Verse parseVerse(String verse) {
  final verseMatch = verseMatcher.firstMatch(verse);
  String source;
  String number;

  if (verseMatch != null) {
    final firstSpace = verse.indexOf(' ');
    number = verse.substring(0, firstSpace);
    source = verse.substring(firstSpace + 1);
  } else {
    number = '';
    source = verse;
  }

  var scanner = StringScanner(source);

  final subVerseMatchers = [
    ...subVerseTextMatchers,
    footnoteMatcher,
    ...specialTextMatchers,
    unmarkedTextMatcher,
  ];

  List<Span> spans = [];
  Span? footnote;

  while (!scanner.isDone) {
    bool isMatch = false;

    for (int i = 0; i < subVerseMatchers.length && !isMatch; ++i) {
      isMatch = scanner.scan(subVerseMatchers[i]);

      if (!isMatch) {
        continue;
      }

      if (scanner.lastMatch!.groupCount < 2) {
        spans.add(Span('', scanner.lastMatch![0]!));
        continue;
      }

      switch (scanner.lastMatch![1]) {
        case 'w':
          // parseWordAttributes(scanner.lastMatch![3]!);
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
          break;
        case 'add':
          // Style
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
          break;
        case 'nd':
          // Style
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
          break;
        case 'wj':
          // Style
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
          break;
        case 'f':
          // final caller = scanner.lastMatch![2]!;
          // final ref = scanner.lastMatch![3]!;

          footnote = createFootnote(scanner.lastMatch![4]!);
          break;
        case 'tl':
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
        default:
          throw UnhandledMarkerError(marker: scanner.lastMatch![1]!);
      }
    }

    if (!isMatch) {
      throw UnmatchedTextError(text: scanner.rest);
    }
  }

  return Verse(
    number,
    spans: spans,
    footnote: footnote,
  );
}
