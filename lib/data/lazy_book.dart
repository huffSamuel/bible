import 'package:bible/data/lazy_chapter.dart';

class LazyBook {
  final String id;
  final String header;
  final String majorTitle;
  final List<LazyChapter> chapters;

  LazyBook({
    required this.id,
    required this.header,
    required this.majorTitle,
    required this.chapters,
  });
}