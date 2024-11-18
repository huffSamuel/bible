import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:objectbox/objectbox.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart' as p;

import '../../../../../packages/usfm/usfm.dart';
import '../../../../common/data/bible_state.dart';
import '../../../select_version/domain/bible_version.dart';
import '../domain/meta_book.dart';

const _assetPathRoot = 'assets/text';
const _stateKey = 'bible_state';


@Singleton()
class BibleRepository {
  final Box<BibleVersion> box;
  final SharedPreferences prefs;

  Bible? _version;

  BibleRepository({
    required this.box,
    required this.prefs,
  });

  BibleState getState() {
    final str = prefs.getString(_stateKey);

    if (str == null) {
      return BibleState(versionId: 1);
    }

    return BibleState.fromJson(jsonDecode(str));
  }

  BibleState setState(BibleState state) {
    prefs.setString(_stateKey, jsonEncode(state.toJson()));

    return state;
  }

  Future<Bible> getBible(int id) async {
    if (id == _version?.id) {
      return _version!;
    }

    final version = box.get(id);

    if (version == null) {
      throw '';
    }

    _version = await _getTranslation(version.abbreviation);

    return _version!;
  }

  Future<LazyBook> getBook(int versionId, String bookId) async {
    if (versionId != _version?.id) {
      await getBible(versionId);
    }

    final fileName = _version!.books.singleWhere((x) => x.id == bookId).file;

    final book = await rootBundle.loadString(
      p.join(
        _assetPathRoot,
        _version!.abbreviation.toLowerCase(),
        fileName,
      ),
    );

    return parseLazy(book);
  }

  Future<Bible> _getTranslation(String abbreviation) async {
    final c = await rootBundle.loadString(p.join(
      _assetPathRoot,
      abbreviation.toLowerCase(),
      'meta.json',
    ));

    return Bible.fromJson(jsonDecode(c));
  }
}
