class NotesRepository {
  ChapterNotes getAnnotations(String book, String chapter) {
    return ChapterNotes.empty(book, chapter);
  }
}

class ChapterNotes {
  final String book;
  final String chapter;

  ChapterNotes({
    required this.book,
    required this.chapter,
  });

  factory ChapterNotes.empty(
    String book,
    String chapter,
  ) =>
      ChapterNotes(
        book: book,
        chapter: chapter,
      );
}

class Note {
  final List<String> verses;
  final String text;

  Note({
    required this.verses,
    required this.text,
  });
}
