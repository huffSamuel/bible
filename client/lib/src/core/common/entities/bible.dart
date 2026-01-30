import 'package:freezed_annotation/freezed_annotation.dart';

import 'book.dart';

part 'bible.freezed.dart';
part 'bible.g.dart';

enum Source {
  assets,
  disk
}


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
}
