import '../verse.dart';

class Paragraph {
  final String? style;
  final List<Verse> verses = [];

  Paragraph({this.style});

  @override
  String toString() {
    return verses.map((x) => x.toString()).join('');
  }
}
