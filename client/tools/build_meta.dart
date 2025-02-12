import 'dart:convert';
import 'dart:io';

enum MatchType { id, verseNumber, chapterNumber, heading }

class Matcher {
  final RegExp pattern;

  Matcher({required this.pattern});

  RegExpMatch? match(String str) => pattern.firstMatch(str);
}

class TypedMatcher {
  final RegExp pattern;
  final MatchType type;

  TypedMatcher({
    required this.pattern,
    required this.type,
  });

  (RegExpMatch?, MatchType) match(String str) =>
      (pattern.firstMatch(str), type);
}

class CallbackMatcher<T> extends Matcher {
  final T Function(T, RegExpMatch match) onMatch;

  CallbackMatcher({required super.pattern, required this.onMatch});
}

const noValue = -1;

void main() {
  final idMatch = RegExp(r'\\id (\w*) .*');
  final verseNumberMatch = RegExp(r'\\v (\d*)');
  final chapterNumberMatch = RegExp(r'\\c (\d*)');
  final headlineMatch = RegExp(r'\\h (.*)');

  final bookMatchers = <CallbackMatcher<MetaBook>>[
    CallbackMatcher(
      pattern: idMatch,
      onMatch: (b, m) => b..id = m[1]!,
    ),
    CallbackMatcher(
      pattern: headlineMatch,
      onMatch: (b, m) => b..title = m[1]!,
    ),
  ];

  final chapterMatchers = [
    TypedMatcher(
      pattern: chapterNumberMatch,
      type: MatchType.chapterNumber,
    ),
    TypedMatcher(
      pattern: verseNumberMatch,
      type: MatchType.verseNumber,
    )
  ];

  final meta = Meta()
    ..translation = 'King James Version + Apocrypha'
    ..abbreviation = 'KJV+A';

  final books = Directory('./assets/text/kjv_a')
      .listSync()
      .whereType<File>()
      .where((x) => x.path.endsWith('.usfm'))
      .toList();

  var previousVerse = noValue;
  var currentChapter = noValue;
  var ignoreBookLevelMatch = false;
  
  for (var i = 0; i < books.length; ++i) {
    ignoreBookLevelMatch = false;
    var metaBook = MetaBook()..file = books[i].path.split('/').last;
    final lines = books[i].readAsLinesSync();

    for (var i = 0; i < lines.length; ++i) {
      bool matched = false;

      // Only match the book level matchers until a verse level matcher has been matched.
      for (var bi = 0;
          bi < bookMatchers.length && !ignoreBookLevelMatch;
          ++bi) {
        if (matched) {
          break;
        }

        final match = bookMatchers[bi].match(lines[i]);

        if (match != null) {
          matched = true;
          metaBook = bookMatchers[bi].onMatch(metaBook, match);
          break;
        }
      }

      for (var ci = 0; ci < chapterMatchers.length; ++ci) {
        if (matched) {
          break;
        }

        final (match, type) = chapterMatchers[ci].match(lines[i]);

        if (match != null) {
          ignoreBookLevelMatch = true;
          matched = true;

          switch (type) {
            case MatchType.verseNumber:
              previousVerse = int.parse(match[1]!);
              break;
            case MatchType.chapterNumber:
              currentChapter = int.parse(match[1]!);

              if (previousVerse != -1) {
                metaBook.chapters.add(previousVerse);
                previousVerse = noValue;
              }

              break;
            default:
              break;
          }
        }
      }
    }

    if (currentChapter > metaBook.chapters.length) {
      metaBook.chapters.add(previousVerse);
    }

    meta.books.add(metaBook);
  }

  File('./assets/text/kjv_a/meta.json').writeAsStringSync(jsonEncode(meta.toJson()));
}

class Meta {
  late String translation;
  late String abbreviation;
  List<MetaBook> books = [];

  Map<String, dynamic> toJson() {
    books.sort((a, b) => a.file.compareTo(b.file));
    return {
      'abbreviation': abbreviation,
      'translation': translation,
      'books': books.map((x) => x.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}

class MetaBook {
  late String id;
  late String title;
  late String file;
  List<int> chapters = [];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'file': file,
      'chapters': chapters,
    };
  }
}
