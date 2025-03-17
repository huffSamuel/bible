// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BookImpl _$$BookImplFromJson(Map<String, dynamic> json) => _$BookImpl(
      chapters: (json['chapters'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      abbreviation: json['abbreviation'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$$BookImplToJson(_$BookImpl instance) =>
    <String, dynamic>{
      'chapters': instance.chapters,
      'abbreviation': instance.abbreviation,
      'name': instance.name,
    };
