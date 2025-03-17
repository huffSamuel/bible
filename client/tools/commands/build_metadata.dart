import 'dart:convert';
import 'dart:io';
import 'package:usfm/usfm.dart' as usfm;

import '../internal/bible_builder.dart';
import '../internal/book_builder.dart';
import '../internal/domain/translation_metadata.dart';

String filename(String path) => path.split(Platform.pathSeparator).last;

void buildMetadata() {
  final source = Directory('../data/text');

  for (final dir
      in source.listSync(followLinks: false).whereType<Directory>()) {
    _buildMetadata(dir);
  }
}

void _buildMetadata(Directory source) {
  final file = File(source.path + '/meta.json');

  final meta = TranslationMetadata.fromJson(
    jsonDecode(file.readAsStringSync()),
  );

  final builder = BibleBuilder()
    ..title(meta.name)
    ..abbreviation(meta.abbreviation);
  final bookBuilder = BookBuilder();

  final sourceFiles = source
      .listSync()
      .whereType<File>()
      .where((x) => x.path.endsWith('.usfm'))
      .toList();

  for (var i = 0; i < sourceFiles.length; ++i) {
    final text = sourceFiles[i].readAsStringSync();
    final book = bookBuilder.build(
      filename(sourceFiles[i].path),
      usfm.parse(text),
    );

    builder.addBook(book);
  }

  var dir = Directory('../data/text/${meta.abbreviation}');

  if (!dir.existsSync()) {
    dir.createSync(recursive: true);
  }

  file.writeAsStringSync(
    jsonEncode(builder.build().toJson()),
  );
}
