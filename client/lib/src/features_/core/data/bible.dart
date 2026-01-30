import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/bible.dart';
import 'book.dart';

part 'bible.freezed.dart';
part 'bible.g.dart';

@freezed
abstract class Bible with _$Bible {
  const Bible._();

  const factory Bible({
    required String abbreviation,
    required String language,
    required String title,
    required List<Book> books,
  }) = _Bible;

  factory Bible.fromJson(Map<String, dynamic> json) => _$BibleFromJson(json);

  factory Bible.fromEntity(BibleEntity entity) => Bible(
    abbreviation: entity.abbreviation,
    language: entity.language,
    title: entity.title,
    books: entity.books.map((x) => Book.fromEntity(x)).toList(),
  );

  BibleEntity toEntity() {
    return BibleEntity(
      abbreviation: abbreviation,
      language: language,
      title: title,
    );
  }
}