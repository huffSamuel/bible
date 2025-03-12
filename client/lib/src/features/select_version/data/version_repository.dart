import 'package:injectable/injectable.dart';
import 'package:objectbox/objectbox.dart';

import '../domain/bible_version.dart';

final _kjv = MetaBible(
  id: 1,
  abbreviation: 'KJV',
  title: 'King James Version',
);

final _asv = MetaBible(
  id: 2,
  abbreviation: 'ASV',
  title: 'American Standard Version',
);

final _niv = MetaBible(
  id: 3,
  abbreviation: 'NIV',
  title: 'New International Version',
);

final _esv = MetaBible(
  id: 4,
  abbreviation: 'ESV',
  title: 'English Standard Version',
);

@injectable
class VersionRepository {
  final Box<MetaBible> box;

  VersionRepository({
    required this.box,
  });

  List<MetaBible> getAll() {
    // Network call to get all known translations
    final bibleVersions = [
      _kjv,
      _asv,
      _niv,
      _esv,
    ];

    return bibleVersions;
  }

  List<MetaBible> getOnDevice() {
    return box.getAll();
  }
}
