class ReaderTextStyleOption {
  final String? fontFamily;
  final String name;
  final double? wordSpacing;
  final double? height;
  final double? fontSize;

  ReaderTextStyleOption({
    this.fontFamily,
    required this.name,
    this.wordSpacing,
    this.height,
    this.fontSize,
  });
}

final List<ReaderTextStyleOption> readerTextStyleOptions = [
  ReaderTextStyleOption(name: 'Default'),
  ReaderTextStyleOption(
    fontFamily: 'Montserrat',
    name: 'Montserrat',
    wordSpacing: 0.75,
    height: 1.55,
    fontSize: 16.0,
  ),
  ReaderTextStyleOption(
    fontFamily: 'OpenDyslexic',
    name: 'OpenDyslexic',
    wordSpacing: null,
    height: 1.55,
    fontSize: 16.0,
  ),
  ReaderTextStyleOption(
      fontFamily: 'Arvo',
      name: 'Arvo',
      wordSpacing: 1.25,
      height: 1.55,
      fontSize: 16.0),
];
