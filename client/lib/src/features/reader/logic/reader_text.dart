import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'current_bible.dart';
import 'current_book.dart';
import 'current_chapter.dart';

part 'reader_text.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentBible, CurrentBookIndex, CurrentChapterIndex])
Future<String?> readerText(Ref ref) async {
  final bible = ref.watch(currentBibleProvider);
  final bookIndex = ref.watch(currentBookIndexProvider);
  final chapterIndex = ref.watch(currentChapterIndexProvider);

  // using the location get the source text from the file system
  // load a chapter at a time.

  if (bible == null || !bookIndex.hasValue || bookIndex.value == null || !chapterIndex.hasValue || chapterIndex.value == null) {
    return null;
  }

  final bookAbbreviation = bible.books[bookIndex.value!].abbreviation.toUpperCase();
  final filename = '$bookAbbreviation-${chapterIndex.value! + 1}.usfm';
  final filepath = path.join('assets/text', bible.abbreviation, filename);
  
  final text = await rootBundle.loadString(filepath);

  return text;
}