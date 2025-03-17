import 'package:bible/src/common/invariant/invariant.dart';
import 'package:bible/src/features/reader/domain/book.dart';

import '../data/book_name_map.dart';

class MetaBook {
  final int order;
  final String title;
  final List<MetaChapter> chapters;

  MetaBook({
    required this.order,
    required this.title,
    required this.chapters,
  });

  Book toBook() {
    invariant(bookNameMap[title] != null, message: 'Unknown book $title');

    return Book(
        name: title,
        chapters: chapters.map((x) => x.verses).toList(),
        abbreviation: bookNameMap[title]!,
      );
  } 
}

class MetaChapter {
  final int verses;

  MetaChapter({
    required this.verses,
  });
}
