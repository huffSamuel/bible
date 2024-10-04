final subVerseTextMatchers = [
  RegExp(r'\\\+?(w) (.*?)\|(.*?)\\\+?w\*'),
  RegExp(r'\\\+?(add) (.*?)\\\+?add\*'),
  RegExp(r'\\\+?(nd) (.*?)\\\+?nd\*'),
  RegExp(r'\\(wj) (.*?)\\wj\*'),
];

final footnoteMatcher = RegExp(r'\\(f) ([+-?]) (?:\\fr (.*?) )(.*?)\\f\*');
final unmarkedTextMatcher =
    RegExp('[\\s\\w{L},:\\.;\\?!\\(\\)¶"\'’`—\\-\\[\\]…]+', unicode: true);

final specialTextMatchers = [
  RegExp(r'\\(tl) (.*)\\tl\*'),
];

final paragraphMatchers = [
  RegExp(r'^\\(id) (\w*) (.*)$'),
  RegExp(r'^\\(usfm) (\d+(?:\.\d+))$'),
  RegExp(r'^\\(h) (.*)$'),
  RegExp(r'^\\(toc)(\d)? (.*)$'),
  RegExp(r'^\\(mt)(\d)? (.*)$'),
  RegExp(r'^\\(c) (\d)+$'),
  RegExp(r'^\\(p)(?: (.*))?$'),
];

final verseMatcher = RegExp(r'^\\(v) (\d+ .*)$');

final subChapterMatchers = [
  verseMatcher,
  RegExp(r'^\\(q)(\d)?( .*)?$'),
  RegExp(r'^\\(b)$'),
  RegExp(r'^\\(d) (.*)$'),
  RegExp(r'^\\(s)(\d)+ (.*)$'),
];
