import 'dart:convert';
import 'dart:io';

import 'package:get_it/get_it.dart';

import '../../../common/data/object_box.dart';
import '../../../common/ioc.dart';
import '../../core/data/async_init_service.dart';
import '../../core/data/bible.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

Future<Map<String, dynamic>> getAssetManifest() async {
  final manifestJson = await rootBundle.loadString('AssetManifest.json');
  final manifest = jsonDecode(manifestJson) as Map<String, dynamic>;

  return manifest;

  // final items = <DropdownMenuItem<String>>[];

  // for (final entry in manifest.entries) {
  //   final values = entry.value as List<dynamic>;
  //   final value = values[0] as String;
  //   final paths = value.split('/');
  //   final fileName = paths[paths.length - 1];

  //   if (!fileName.endsWith('usfm')) {
  //     continue;
  //   }

  //   items.add(
  //     DropdownMenuItem(child: Text(fileName), value: value),
  //   );
  // }
}

@injectable
@preResolve
class FirstLaunchService implements AsyncInitService {
  @factoryMethod
  static Future<FirstLaunchService> create(ObjectBox db) async {
    final svc = FirstLaunchService(db);

    await svc.init();

    return svc;
  }

  final ObjectBox _database;

  const FirstLaunchService(ObjectBox db) : _database = db;

  Future<void> _copyFiles(Directory dest) async {
    final assetManifest = await getAssetManifest();
    final translations =
        assetManifest.entries.where((e) => e.key.startsWith('assets/text'));
    final textFiles = translations.where((e) => e.key.endsWith('.usfm'));

    for (final textFile in textFiles) {
      final segments = textFile.key.split('/');
      final targetPath =
          path.join(dest.path, segments[segments.length - 2], segments.last);
      final target = File(targetPath);

      if (await target.exists()) {
        continue;
      }

      if (!(await target.parent.exists())) {
        await target.create(recursive: true);
      }

      final bytes = await rootBundle.load(textFile.key);
      await target.writeAsBytes(bytes.buffer.asUint8List());
    }

    final metaFiles = translations.where((x) => x.key.endsWith('meta.json'));

    for (final metaEntry in metaFiles) {
      final meta = await rootBundle.loadString(metaEntry.key);
      final bible = Bible.fromJson(jsonDecode(meta));

      final bibleEntity = bible.toEntity();
      bibleEntity.books.addAll(bible.books.map((x) => x.toEntity()));

      _database.bibles.put(bibleEntity);
    }

    final hash = await rootBundle.load('assets/textVersion');
    final hashFile = File(path.join(dest.parent.path, 'textVersion'));

    hashFile.writeAsBytes(hash.buffer.asUint8List());
  }

  Future<bool> _shouldInit(Directory supportDir) async {
    final hashfile = File(path.join(supportDir.path, 'textVersion'));

    if (!await hashfile.exists()) {
      return true;
    }

    final assetHash = await rootBundle.loadString('assets/textVersion');

    final hash = await hashfile.readAsString();

    return hash != assetHash;
  }

  @override
  Future<void> init() async {
    print('init first launch');
    final supportDir = await getApplicationSupportDirectory();

    if (!await _shouldInit(supportDir)) {
      return;
    }

    final dest = Directory(path.join(supportDir.path, 'text'));

    await _copyFiles(dest);
  }
}
