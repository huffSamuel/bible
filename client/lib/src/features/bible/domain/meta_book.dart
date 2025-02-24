import 'package:freezed_annotation/freezed_annotation.dart';

part 'meta_book.freezed.dart';

@freezed
class Bible with _$Bible {
  const factory Bible({
    /// The unique ID of this translation
    required int id,

    /// The name of this translation.
    /// Example: `King James Version`
    required String name,

    /// The abbreviation of this translation.
    /// Example: `KJV`
    required String abbreviation,

    /// The list of books in this translation.
    List<MetaBook>? books,
  }) = _Bible;
}

@freezed
/// Metadata about a single book
class MetaBook with _$MetaBook {
  const factory MetaBook({
    required String id,
    required String title,
    required List<MetaChapter> chapters,
  }) = _MetaBook;
}

@freezed
class MetaChapter with _$MetaChapter {
  const factory MetaChapter({
    required int index,
    required int verses,
  }) = _MetaChapter;
}
