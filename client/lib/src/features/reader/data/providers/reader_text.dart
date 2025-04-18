import 'current_bible.dart';
import 'current_book.dart';
import 'current_chapter.dart';
import '../../../core/data/bible.dart';
import '../../../core/data/book.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../common/ioc.dart';
import '../../../../common/service/file_system_service.dart';

part 'reader_text.g.dart';

@injectable
class TextRepository {
  final FileSystemService _fileSystemService;

  TextRepository({
    required FileSystemService fileSystemService,
  }) : _fileSystemService = fileSystemService;

  Future<String?> get(Bible bible, Book book, int chapter) async {
    final file = await _fileSystemService.getFileHandle([
      'text',
      bible.abbreviation,
      '${book.abbreviation.toUpperCase()}-$chapter.usfm'
    ]);

    return file.readAsString();
  }
}

@Riverpod(keepAlive: true, dependencies: [
  CurrentBible,
  CurrentBook,
  CurrentChapter
])
Future<String?> readerText(Ref ref) async {
  final repository = ioc<TextRepository>();

  final bible = ref.watch(currentBibleProvider);
  final book = ref.watch(currentBookProvider);
  final chapter = ref.watch(currentChapterProvider);

  if (book == null || chapter == null) {
    return Future.value(null);
  }

  final text = await repository.get(bible, book, chapter);

  return text;
}
