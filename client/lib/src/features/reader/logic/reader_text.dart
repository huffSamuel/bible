import 'package:flutter/services.dart';
import 'package:logger/logger.dart';
import 'package:path/path.dart' as path;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../common/ioc.dart';
import '../../../core/common/providers/current_bible.dart';
import '../../../core/common/providers/current_book.dart';
import '../../../core/common/providers/current_chapter.dart';

part 'reader_text.g.dart';

@Riverpod(
  keepAlive: true,
  dependencies: [CurrentBible, CurrentBookIndex, CurrentChapterIndex],
)
Future<String?> readerText(Ref ref) async {
  final logger = ioc.get<Logger>();

  final bible = ref.watch(currentBibleProvider);
  final bookIndex = ref.watch(currentBookIndexProvider);
  final chapterIndex = ref.watch(currentChapterIndexProvider);

  // using the location get the source text from the file system
  // load a chapter at a time.

  if (bible == null ||
      !bookIndex.hasValue ||
      bookIndex.value == null ||
      !chapterIndex.hasValue ||
      chapterIndex.value == null) {
    return null;
  }

  final book = bible.books[bookIndex.value!];

  final bookAbbreviation = book.abbreviation.toUpperCase();
  final chapterName = book.chapters[chapterIndex.value!].name;
  final filename = '$bookAbbreviation-$chapterName.usfm';
  final filepath = path.join('assets/text', bible.abbreviation, filename);

  logger.t('Loading file $filepath');

  try {
    final text = await rootBundle.loadString(filepath);

    return text;
  } catch (error) {
    logger.e('Failed to load $filepath', error: error);
  }
}
