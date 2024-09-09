import 'package:bible/data/matcher.dart';
import 'package:bible/data/verse_parser.dart';

import 'usfm_parser.dart';

enum _MatchType { paragraph, verse }

final _matchers = [
  Matcher(_MatchType.paragraph, RegExp(r'^\\p$')),
  Matcher(_MatchType.verse, RegExp(r'^\\v (\d+) (.*)$')),
];

class LazyChapter {
  final String number;
  final List<String> lines;

  LazyChapter({
    required this.number,
    required this.lines,
  });

  Chapter evaluate() {
    final c = Chapter(number: number);
    Paragraph? p;

    for (int i = 0; i < lines.length; ++i) {
      bool isMatched = false;

      for (int j = 0; j < _matchers.length; ++j) {
        final r = _matchers[j].match(lines[i]);

        if (r.isMatch) {
          isMatched = true;

          switch (r.matchType) {
            case _MatchType.paragraph:
              if (p != null) {
                c.paragraphs.add(p);
              }
              p = Paragraph();
              break;
            case _MatchType.verse:
              if (p == null) {
                throw Error();
              }
              p.verses.add(Verse(
                number: r.group(1)!,
                text: r.group(2)!,
              ));
              break;
          }
        }
      }

      if (!isMatched) {
        print('No match for line');
      }
    }

    return c;
  }
}
