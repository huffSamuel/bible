import 'package:bible/src/common/data/object_box.dart';
import 'package:objectbox/objectbox.dart';

import '../domain/bible_version.dart';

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

final _niv = BibleVersion(
  id: 3,
  abbreviation: 'NIV',
  title: 'New International Version',
);

final _esv = BibleVersion(
  id: 4,
  abbreviation: 'ESV',
  title: 'English Standard Version',
);

class VersionRepository {
  final Box<BibleVersion> box;

  VersionRepository({
    required this.box,
  });

  List<BibleVersion> getAll() {
    // Network call to get all known translations
    final bibleVersions = [
      _kjv,
      _asv,
      _niv,
      _esv,
    ];

    return bibleVersions;
  }

  List<BibleVersion> getOnDevice() {
    return box.getAll();
  }
}
