import 'package:flutter/rendering.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reader_text_style.g.dart';

@riverpod
class ReaderTextStyle extends _$ReaderTextStyle {
  @override
  TextStyle? build() => null;

  void set(TextStyle style) {
    state = style;
  }
}
