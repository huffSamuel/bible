import 'dart:async';

import 'package:rxdart/subjects.dart';

import '../domain/translation.dart';

const _kjv = BibleVersion(
  id: 1,
  abbreviation: 'KJV',
  title: 'King James Version',
);

const _asv = BibleVersion(
  id: 2,
  abbreviation: 'ASV',
  title: 'American Standard Version',
);

const _niv = BibleVersion(
  id: 3,
  abbreviation: 'NIV',
  title: 'New International Version',
);

const _esv = BibleVersion(
  id: 4,
  abbreviation: 'ESV',
  title: 'English Standard Version',
);

class VersionRepository {
  List<BibleVersion> getAll() {
    // Network call to get all known translations
    final bibleVersions = [
      _kjv,
      _niv,
      _niv,
      _esv,
    ];

    return bibleVersions;
  }

  List<BibleVersion> getOnDevice() {
    return [
      _kjv,
      _asv,
    ];
  }
}