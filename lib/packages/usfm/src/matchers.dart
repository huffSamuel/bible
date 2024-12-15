final subVersePatterns = [
  RegExp(r'\\\+?(w) (.*?)\|(.*?)\\\+?w\*'),
  RegExp(r'\\\+?(add) (.*?)\\\+?add\*'),
  RegExp(r'\\\+?(nd) (.*?)\\\+?nd\*'),
  RegExp(r'\\(wj) (.*?)\\wj\*'),
];

final footnotePattern = RegExp(r'\\(f) ([+-?]) (?:\\fr (.*?) )(.*?)\\f\*');
final unmarkedTextPattern =
    RegExp('[\\s\\w{L},:\\.;\\?!\\(\\)¶"\'’`—\\-\\[\\]…]+', unicode: true);

final specialTextPatterns = [
  RegExp(r'\\(tl) (.*)\\tl\*'),
];

final paragraphPatterns = [
  RegExp(r'^\\(id) (\w*) (.*)$'),
  RegExp(r'^\\(usfm) (\d+(?:\.\d+))$'),
  RegExp(r'^\\(h) (.*)$'),
  RegExp(r'^\\(toc)(\d)? (.*)$'),
  RegExp(r'^\\(mt)(\d)? (.*)$'),
  RegExp(r'^\\(c) (\d)+$'),
  RegExp(r'^\\(p)(?: (.*))?$'),
  RegExp(r'^\\(nb)'),
];

final paragraphMatchers =
    paragraphPatterns.map((x) => Matcher.paragraph(x)).toList();

final versePattern = RegExp(r'^\\(v) (\d+) (.*)$');
final verseMatcher = Matcher.character(versePattern);

final subChapterPatterns = [
  RegExp(r'^\\(q)(\d)?( .*)?$'),
  RegExp(r'^\\(b)$'),
  RegExp(r'^\\(d) (.*)$'),
  RegExp(r'^\\(s)(\d)+ (.*)$'),
];

final subChapterMatchers = [
  ...subChapterPatterns.map((x) => Matcher.paragraph(x))
];

class Matcher {
  final RegExp pattern;
  final MatchType type;

  const Matcher._({required this.pattern, this.type = MatchType.paragraph});

  factory Matcher.paragraph(RegExp pattern) => Matcher._(
        pattern: pattern,
      );

  factory Matcher.character(RegExp pattern) => Matcher._(
        pattern: pattern,
        type: MatchType.character,
      );

  Match? match(String input) {
    final m = pattern.firstMatch(input);

    if (m == null) {
      return null;
    }

    return Match(
      type: type,
      match: m,
    );
  }
}

class Match {
  final RegExpMatch match;
  final MatchType type;

  String get marker => match[1]!;

  String? operator [](int group) => match[group];

  Match({
    required this.match,
    required this.type,
  });
}

enum MatchType {
  character,
  paragraph,
}
