import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/reader_settings.dart';

part 'reader_settings.g.dart';

@Riverpod(keepAlive: true)
ReaderSettings readerSettings(Ref ref) {
  // TODO: Populate from sharedPreference
  return ReaderSettings(scale: 1, wordsInRed: true);
}
