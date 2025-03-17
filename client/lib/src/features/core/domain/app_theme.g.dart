// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_theme.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppThemeModelImpl _$$AppThemeModelImplFromJson(Map<String, dynamic> json) =>
    _$AppThemeModelImpl(
      mode: $enumDecode(_$ThemeModeEnumMap, json['mode']),
    );

Map<String, dynamic> _$$AppThemeModelImplToJson(_$AppThemeModelImpl instance) =>
    <String, dynamic>{
      'mode': _$ThemeModeEnumMap[instance.mode]!,
    };

const _$ThemeModeEnumMap = {
  ThemeMode.system: 'system',
  ThemeMode.light: 'light',
  ThemeMode.dark: 'dark',
};
