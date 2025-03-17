import 'package:bible/src/features/reader/domain/book.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bible.freezed.dart';
part 'bible.g.dart';

@freezed
class Bible with _$Bible {
  const factory Bible({
    required String abbreviation,
    required String language,
    required String title,
    required List<Book> books,
  }) = _Bible;

  factory Bible.fromJson(Map<String, dynamic> json) => _$BibleFromJson(json);
}
