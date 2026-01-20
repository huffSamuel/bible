import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/book.dart';

part 'book.freezed.dart';
part 'book.g.dart';

@freezed
abstract class Book with _$Book {
  const Book._();

  const factory Book({
    required List<int> chapters,
    required String abbreviation,
    required String name,
  }) = _Book;

  factory Book.fromJson(Map<String, dynamic> json) => _$BookFromJson(json);

  factory Book.fromEntity(BookEntity entity) => Book(
    abbreviation: entity.abbreviation,
    name: entity.name,
    chapters: entity.chapters,
  );

  BookEntity toEntity() {
    return BookEntity(
      chapters: chapters,
      abbreviation: abbreviation,
      name: name,
    );
  }
}
