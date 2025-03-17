import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reader_font.g.dart';

@riverpod
class ReaderFont extends _$ReaderFont {
  @override
  TextStyle? build() => null;

  void set(String? name) {
    if (name == null) {
      state = null;
      return;
    }

    state = GoogleFonts.getTextTheme(name).bodyMedium;
  }
}
