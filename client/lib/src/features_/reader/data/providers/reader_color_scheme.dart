import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../wip/theme/domain/reader_color_scheme.dart';

part 'reader_color_scheme.g.dart';

@riverpod
class EffectiveReaderColorScheme extends _$EffectiveReaderColorScheme {
  @override
  ReaderColorScheme? build() {
    return null;
  }

  void set(ReaderColorScheme value) {
    state = value;
  }
}
