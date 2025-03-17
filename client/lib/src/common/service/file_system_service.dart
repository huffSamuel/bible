import 'dart:io';
import 'dart:typed_data';

import 'package:injectable/injectable.dart';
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
}
