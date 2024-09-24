import '../verse.dart';

class LazyParagraph {
  final String marker;
  final List<String> lines = [];

  LazyParagraph({required this.marker});

  List<Verse> evaluate() {
    final spans = <Verse>[];

    for(var verse in lines) {
      spans.add(parseVerse(verse));
    }

    return spans;
  }
}