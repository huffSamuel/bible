// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BibleImpl _$$BibleImplFromJson(Map<String, dynamic> json) => _$BibleImpl(
      abbreviation: json['abbreviation'] as String,
      language: json['language'] as String,
      title: json['title'] as String,
      books: (json['books'] as List<dynamic>)
          .map((e) => Book.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$BibleImplToJson(_$BibleImpl instance) =>
    <String, dynamic>{
      'abbreviation': instance.abbreviation,
      'language': instance.language,
      'title': instance.title,
      'books': instance.books,
    };
