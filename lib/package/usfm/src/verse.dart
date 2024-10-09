import 'package:string_scanner/string_scanner.dart';

import 'error/unhandled_marker_error.dart';
import 'error/unmatched_text_error.dart';
import 'matchers.dart';
import 'span.dart';

class Line {
  final String? verseNumber;
  final List<Span> spans;
  final Span? footnote;

  Line({
    required this.spans,
    this.footnote,
    this.verseNumber,
  });

  @override
  String toString() {
    return spans.map((x) => x.toString()).join('');
  }
}

List<Span> _parse(String source) {
  var scanner = StringScanner(source);

  final subVerseMatchers = [
    ...subVersePatterns,
    footnotePattern,
    ...specialTextPatterns,
    unmarkedTextPattern,
  ];

  List<Span> spans = [];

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

          // footnote = createFootnote(scanner.lastMatch![4]!);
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

  return spans;
}

Line parseLine(String verse) {
  final verseMatch = versePattern.firstMatch(verse);

  final spans = verseMatch == null ? _parse(verse) : _parse(verseMatch[3]!);

  // final spans = verseMatch == null
  //     ? _parse(verse)
  //     : [
  //         // TODO: Apply verse number style to this
  //         Span('', verseMatch[2]! + ' '),
  //         ..._parse(verseMatch[3]!),
  //       ];

  return Line(
    spans: spans,
    footnote: Span('', ''),
    verseNumber: verseMatch?[2],
  );
}
