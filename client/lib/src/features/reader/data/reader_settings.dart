import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'text_style_json_converter.dart';

part 'reader_settings.freezed.dart';
part 'reader_settings.g.dart';

@freezed
abstract class ReaderSettings with _$ReaderSettings {
  const ReaderSettings._();

  const factory ReaderSettings({
    required double scale,
    required bool wordsInRed,
    @TextStyleJsonConverter() TextStyle? textStyle,
  }) = _ReaderSettings;

  factory ReaderSettings.fromJson(Map<String, dynamic> json) =>
      _$ReaderSettingsFromJson(json);
}
