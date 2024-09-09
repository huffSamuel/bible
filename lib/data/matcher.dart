
class MatchResult<T> {
  final Match? match;
  final T matchType;

  MatchResult(this.match, this.matchType);

  bool get isMatch => match != null;
  String? group(int index) => match?.group(index);
}

class Matcher<T> {
  final Pattern pattern;
  final T matchType;

  Matcher(this.matchType, this.pattern);

  MatchResult<T> match(String text) {
    return MatchResult<T>(pattern.matchAsPrefix(text), matchType);
  }
}