import 'package:bible/src/core/util/strings.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/data/object_box.dart';
import '../../../common/ioc.dart';
import '../../core/data/bible.dart';

@injectable
class CurrentBibleRepository {
  final SharedPreferences _sharedPreferences;
  final LocalBibleRepository _bibleRepository;

  CurrentBibleRepository({
    required SharedPreferences sharedPreferences,
    required LocalBibleRepository bibleRepository,
  }) : _sharedPreferences = sharedPreferences,
       _bibleRepository = bibleRepository;

  Bible get() {
    final abbreviation =
        _sharedPreferences.getString('current_bible_abbreviation') ?? 'kjv';

    return _bibleRepository.get(abbreviation);
  }

  Future<void> set(Bible bible) {
    return _sharedPreferences.setString(
      'current_bible_abbreviation',
      bible.abbreviation,
    );
  }
}

// TODO: Track local bibles in ObjectBox
// Use hash to ensure bibles exist on disk
@injectable
class LocalBibleRepository {
  final ObjectBox _database = ioc();

  List<Bible> getAll() {
    var all = _database.bibles
        .getAll()
        .map((x) => Bible.fromEntity(x))
        .toList();
    return all;
  }

  Bible get(String abbreviation) {
    return getAll().firstWhere(
      (x) => Strings.equalsIgnoreCase(x.abbreviation, abbreviation),
    );
  }
}
