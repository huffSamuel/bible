import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../objectbox.g.dart';
import '../../features/core/domain/bible.dart';

class ObjectBox {
  late final Store store;

  late final Box<BibleEntity> bibles;

  ObjectBox._create(this.store) {
    bibles = store.box<BibleEntity>();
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
