import 'package:freezed_annotation/freezed_annotation.dart';

import 'chapter.dart';

part 'book.freezed.dart';
part 'book.g.dart';

@freezed
abstract class Book with _$Book {
  const Book._();

  const factory Book({
    required List<Chapter> chapters,
    required String abbreviation,
    required String name,
  }) = _Book;

  factory Book.fromJson(Map<String, dynamic> json) => _$BookFromJson(json);
}