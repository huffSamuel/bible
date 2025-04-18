import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/data/object_box.dart';
import '../../../common/ioc.dart';
import '../../core/data/bible.dart';

class CurrentBibleRepository {
  final _sharedPreferences = ioc<SharedPreferences>();
  final _bibleRepository = LocalBibleRepository();

  Bible get() {
    final abbreviation = _sharedPreferences.getString('current_bible_abbreviation') ?? 'kjv';

    return _bibleRepository.get(abbreviation);
  }

  Future<void> set(Bible bible) {
    return _sharedPreferences.setString('current_bible_abbreviation', bible.abbreviation);
  }
}

// TODO: Track local bibles in ObjectBox
// Use hash to ensure bibles exist on disk
class LocalBibleRepository {
  final ObjectBox _database = ioc();

  List<Bible> getAll() {
    return _database.bibles.getAll().map((x) => Bible.fromEntity(x)).toList();
  }

  Bible get(String abbreviation) {
    return getAll().singleWhere(
      (x) => x.abbreviation.toLowerCase() == abbreviation.toLowerCase(),
    );
  }
}