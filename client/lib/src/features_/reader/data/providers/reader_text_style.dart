import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/reader_text_style_option.dart';

part 'reader_text_style.g.dart';

@riverpod
class ReaderTextStyle extends _$ReaderTextStyle {
  @override
  ReaderTextStyleOption? build() => defaultReaderTextStyle;

  void set(ReaderTextStyleOption style) {
    state = style;
  }
}
