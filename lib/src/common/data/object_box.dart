import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../objectbox.g.dart';
import '../../features/select_version/domain/bible_version.dart';

final _kjv = BibleVersion(
  id: 1,
  abbreviation: 'KJV',
  title: 'King James Version',
);

final _asv = BibleVersion(
  id: 2,
  abbreviation: 'ASV',
  title: 'American Standard Version',
);

class ObjectBox {
  late final Store store;

  late final Box<BibleVersion> versionBox;

  ObjectBox._create(this.store) {
    versionBox = store.box<BibleVersion>();

    if (versionBox.get(1) == null) {
      versionBox.put(_kjv);
    }

    if (versionBox.get(2) == null) {
      versionBox.put(_asv);
    }
  }

  static Future<ObjectBox> create() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final objectBoxDirectory = Directory(p.join(docsDir.path, 'objectbox'));

    if (!await objectBoxDirectory.exists()) {
      await objectBoxDirectory.create(recursive: true);
    }

    // final dbFile = File(p.join(objectBoxDirectory.path, 'data.mdb'));
    // if (!await dbFile.exists()) {
    //   final data = await rootBundle.load('assets/databases/data.mdb');
    //   await dbFile.writeAsBytes(data.buffer.asUint8List());
    // }

    final store = await openStore(directory: objectBoxDirectory.path);
    return ObjectBox._create(store);
  }
}
