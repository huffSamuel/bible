import 'dart:convert';
import 'dart:io';

import '../internal/domain/translation_metadata.dart';
import '../internal/read_usfm.dart';
import '../internal/safe_file_name.dart';

void createChapterFiles() {
  final source = Directory('../data/text');

  final dirs = source.listSync(followLinks: false).whereType<Directory>();

  for (final dir in dirs) {
    _createChapterFiles(dir);
  }
}

void _createChapterFiles(Directory dir) {
  final metaFile = File('${dir.path}/meta.json');
  final meta = TranslationMetadata.fromJson(
    jsonDecode(metaFile.readAsStringSync())
  );
  
  final destPath = './assets/text/${meta.abbreviation}';
  final target = Directory(destPath);

  if (!target.existsSync()) {
    target.createSync(recursive: true);
  }

  final source = readUsfmFiles(dir.path);

  for (var i = 0; i < source.length; ++i) {
    final lines = source[i].readAsLinesSync();

    var chapterIndex = '';
    var bookTitle = '';
    var preambleBuffer = StringBuffer();
    var line = 0;

    for (line = 0;
        line < lines.length && !lines[line].startsWith('\\c');
        line++) {
      preambleBuffer.writeln(lines[line]);

      if (lines[line].startsWith('\\h')) {
        bookTitle = lines[line].substring(3).trim();
      }
    }

    StringBuffer? chapterBuffer;

    do {
      if (line >= lines.length) {
        chapterBuffer = chapterBuffer ?? StringBuffer(preambleBuffer.toString());
        break;
      }

      if (lines[line].startsWith('\\c')) {
        if (chapterBuffer != null) {
          writeFile(bookTitle, chapterIndex, destPath, chapterBuffer);
        }

        chapterIndex = lines[line].substring(3).trim();
        chapterBuffer = StringBuffer(preambleBuffer.toString())
          ..writeln(lines[line]);
      } else {
        chapterBuffer!.writeln(lines[line]);
      }
      ++line;
    } while (line < lines.length);

    writeFile(bookTitle, chapterIndex, destPath, chapterBuffer);
  }
}

void writeFile(String bookTitle, String chapterIndex, String destPath,
    StringBuffer chapterBuffer) {
  final fileName = '${bookCode(bookTitle)}-$chapterIndex.usfm';

  File('$destPath/$fileName').writeAsString(chapterBuffer.toString());
}
