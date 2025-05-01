import 'dart:io';

import 'package:bible/src/features/core/domain/feature_flag.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../objectbox.g.dart';
import '../../features/core/domain/bible.dart';

class ObjectBox {
  late final Store store;

  late final Box<BibleEntity> bibles;
  late final Box<FeatureFlag> features;

  ObjectBox._create(this.store) {
    bibles = store.box<BibleEntity>();
    features = store.box<FeatureFlag>();
  }

  static Future<ObjectBox> create() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final objectBoxDirectory = Directory(p.join(docsDir.path, 'objectbox'));

    if (!await objectBoxDirectory.exists()) {
      await objectBoxDirectory.create(recursive: true);
    }

    final store = await openStore(directory: objectBoxDirectory.path);
    return ObjectBox._create(store);
  }
}
