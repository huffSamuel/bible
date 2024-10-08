import 'dart:collection';

const defaultReaderFont = 'Montserrat';

const nativeFonts = [
  defaultReaderFont,
  'OpenDyslexic',
  'Arvo',
];


class FontService {
  final List<String> _fontFamilies = [
    ...nativeFonts,
  ];

  UnmodifiableListView<String> get fontFamilies =>
      UnmodifiableListView(_fontFamilies);

  Future<void> download() {
    return Future.value();
  }
}
