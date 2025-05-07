import 'dart:io';
import 'dart:typed_data';

import 'package:injectable/injectable.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

@injectable
class FileSystemService {
  Directory? _documentDirectory;

  Future<File> getFileHandle(List<String> pathSegments) async {
    final dir = _documentDirectory ??= await getApplicationSupportDirectory();

    return File([dir.path, ...pathSegments].join(Platform.pathSeparator));
  }

  Future<File> saveFile(List<String> pathSegments, Uint8List bytes) async {
    final file = await getFileHandle(pathSegments);

    await file.create(recursive: true);
    return await file.writeAsBytes(bytes);
  }

  Future<int?> getDirectory(String path) async {
    final d = Directory(join(
        (_documentDirectory ??= await getApplicationSupportDirectory()).path,
        'text',
        path));

    int totalSize = 0;

    try {
      if (d.existsSync()) {
        d
            .listSync(recursive: true, followLinks: false)
            .forEach((FileSystemEntity entity) {
          if (entity is File) {
            totalSize += entity.lengthSync();
          }
        });
      }
    } catch (e) {
      print(e.toString());
    }

    return totalSize;
  }
}