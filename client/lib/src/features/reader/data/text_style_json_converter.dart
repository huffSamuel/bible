import 'package:flutter/material.dart' show TextStyle;
import 'package:freezed_annotation/freezed_annotation.dart';

class TextStyleJsonConverter
    extends JsonConverter<TextStyle?, Map<String, dynamic>> {
  const TextStyleJsonConverter();

  @override
  TextStyle? fromJson(Map<String, dynamic> json) {
    if (json.isEmpty) {
      return null;
    }

    return TextStyle(
      fontFamily: json['fontFamily'] as String?,
      wordSpacing: json['wordSpacing'] as double?,
      height: json['height'] as double?,
      fontSize: json['fontSize'] as double?,
    );
  }

  @override
  Map<String, dynamic> toJson(TextStyle? object) {
    if (object == null) {
      return {};
    }

    return <String, dynamic>{
      if (object.fontFamily != null) ...{'fontFamily': object.fontFamily},
      if (object.wordSpacing != null) ...{'wordSpacing': object.wordSpacing},
      if (object.height != null) ...{'height': object.height},
      if (object.fontSize != null) ...{'fontSize': object.fontSize},
    };
  }
}
