// TODO: This needs to support the USFM syntax

class VerseOfTheDay {
  final String reference;
  final String translation;
  final String text;
  final Uri? backgroundImageUrl;

  VerseOfTheDay({
    required this.reference,
    required this.translation,
    required this.text,
    this.backgroundImageUrl,
  });
}
