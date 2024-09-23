import 'package:string_scanner/string_scanner.dart';

import 'error/unmatched_text_error.dart';
import 'matchers.dart';
import 'span.dart';

final footnoteMarkers = [
  RegExp(r'\\(ft) (.*)'),
];

Span createFootnote(String text) {
  if (text.startsWith('\\ft') && !text.substring(2).contains('\\')) {
    return Span('', text.substring('\\ft'.length));
  }

  return Span('', '', children: parseFootnote(text.substring('\\ft'.length)));
}

List<Span> parseFootnote(String text) {
  var scanner = StringScanner(text);

  final matchers = [
    ...footnoteMarkers,
    ...subVerseTextMatchers,
    unmarkedTextMatcher
  ];

  List<Span> spans = [];

  while (!scanner.isDone) {
    bool isMatch = false;

    for (int i = 0; i < matchers.length && !isMatch; ++i) {
      isMatch = scanner.scan(matchers[i]);

      if (!isMatch) {
        continue;
      }

      // Unmarked text
      if (scanner.lastMatch!.groupCount < 2) {
        spans.add(Span('', scanner.lastMatch![0]!));
        continue;
      }

      switch (scanner.lastMatch![1]) {
        case 'ft':
          if (scanner.lastMatch![2]!.contains('\\')) {
            print('Subprocess');
          }
          spans.add(Span(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
        case 'nd':
          // TODO: Style
          spans.add(createSpan(scanner.lastMatch![1]!, scanner.lastMatch![2]!));
        default:
          print('Unprocessed: ${scanner.lastMatch![1]}');
      }
    }

    if (!isMatch) {
      throw UnmatchedTextError(text: scanner.rest);
    }
  }

  return spans;
}
