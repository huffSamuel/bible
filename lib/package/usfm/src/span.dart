import 'package:string_scanner/string_scanner.dart';

import 'error/unmatched_text_error.dart';
import 'matchers.dart';

class Span {
  final String string;
  final String marker;
  final List<Span>? children;

  Span(
    this.marker,
    this.string, {
    this.children,
  });

  @override
  String toString() {
    var sb = StringBuffer(string);

    if (children != null) {
      sb.write(children!.map((x) => x.toString()).join(''));
    }

    return sb.toString();
  }
}

Span createSpan(String marker, String text) {
  if (text.contains(r'\+')) {
    // There is a nested marker, so process recursively
    return Span(marker, '', children: parseSpans(text));
  }

  return Span(marker, text);
}

List<Span> parseSpans(String text) {
  var scanner = StringScanner(text);

  final matchers = [
    ...subVerseTextMatchers,
    ...specialTextMatchers,
    unmarkedTextMatcher,
  ];

  List<Span> spans = [];

  while (!scanner.isDone) {
    bool isMatch = false;

    for (int i = 0; i < matchers.length && !isMatch; ++i) {
      isMatch = scanner.scan(matchers[i]);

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
          // Add translator's addition
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
          break;
        case 'nd':
          // Apply styles to the parent span.
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
          break;
        case 'tl':
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
          break;
        default:
          print('Unhandled: "${scanner.lastMatch![1]}"');
      }
    }

    if (!isMatch) {
      throw UnmatchedTextError(text: scanner.rest);
    }
  }

  return spans;
}
