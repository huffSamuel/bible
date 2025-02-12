class LazyParagraph {
  final String marker;
  final List<String> lines = [];

  // we need to know what verse numbers are contained within a paragraph.

  LazyParagraph({required this.marker});
}