import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

class FileSystemService {
  Directory? _documentDirectory;

  Future<File> getFileHandle(List<String> pathSegments) async {
    final dir = _documentDirectory ??= await getApplicationDocumentsDirectory();

    return File([dir.path, ...pathSegments].join(Platform.pathSeparator));
  }

  Future<File> saveFile(List<String> pathSegments, Uint8List bytes) async {
    final file = await getFileHandle(pathSegments);

    await file.create(recursive: true);
    return await file.writeAsBytes(bytes);
  }
}
