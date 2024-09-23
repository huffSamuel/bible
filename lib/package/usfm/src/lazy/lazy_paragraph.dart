import '../verse.dart';

class LazyParagraph {
  final List<String> verses = [];

  List<Verse> evaluate() {
    final spans = <Verse>[];

    for(var verse in verses) {
      spans.add(parseVerse(verse));
    }

    return spans;
  }
}