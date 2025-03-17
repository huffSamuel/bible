import 'dart:io';

List<File> readUsfmFiles(String path) {
  return Directory(path)
      .listSync()
      .whereType<File>()
      .where((x) => x.path.endsWith('.usfm'))
      .toList();
}
