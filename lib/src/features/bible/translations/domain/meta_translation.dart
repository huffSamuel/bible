/// Metadata about a translation
class MetaTranslation {
  /// The name of this translation.
  /// Example: King James Version
  final String translation;

  /// The abbreviation of this translation.
  /// Example: KJV
  final String abbreviation;

  /// A list of books in this translation.
  final List<MetaBook> books;

  MetaTranslation(this.translation, this.abbreviation, this.books);

  factory MetaTranslation.fromJson(Map<String, dynamic> json) {
    return MetaTranslation(
      json['translation'] as String,
      json['abbreviation'],
      (json['books'] as List<dynamic>)
          .map((x) => MetaBook.fromJson(x))
          .toList(),
    );
  }
}

/// Metadata about a single book
class MetaBook {
  /// Title of this book.
  final String title;

  /// ID of this book.
  final String id;

  /// USFM file that contains the contents of this book.
  final String file;

  /// List of chapters in this book.
  ///
  /// Each index in this list is a chapter; the value of the index is the number
  /// of verses that chapter contains.
  final List<int> chapters;

  MetaBook(this.id, this.title, this.file, this.chapters);

  factory MetaBook.fromJson(Map<String, dynamic> json) {
    return MetaBook(
      json['id'] as String,
      json['title'] as String,
      json['file'] as String,
      (json['chapters'] as List<dynamic>).map((x) => x as int).toList(),
    );
  }
}
