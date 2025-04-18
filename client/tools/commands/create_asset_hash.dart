import 'dart:io';
import 'package:path/path.dart' as path;

Future<void> createAssetHash() async {
  final assets = Directory('assets');
  final source = Directory(path.join(assets.path, 'text'));

  final filePaths = source.listSync(recursive: true).map((x) => x.path);

  final textHashFile = File(path.join(assets.path, 'textVersion'));

  await textHashFile.writeAsString(filePaths.hashCode.toString());
}