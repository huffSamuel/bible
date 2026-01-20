import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_theme.freezed.dart';
part 'app_theme.g.dart';

@freezed
abstract class AppThemeModel with _$AppThemeModel {
  const factory AppThemeModel({
    required ThemeMode mode,
  }) = _AppThemeModel;

  factory AppThemeModel.fromJson(Map<String, dynamic> json) =>
      _$AppThemeModelFromJson(json);
}
