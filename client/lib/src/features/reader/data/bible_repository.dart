import 'dart:convert';

import 'package:bible/src/common/ioc.dart';
import 'package:bible/src/features/reader/domain/bible.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  List<Bible> getAll() {
    return [
      asv,
      kjv,
      kjva,
    ];
  }

  Bible get(String abbreviation) {
    return getAll().singleWhere(
      (x) => x.abbreviation.toLowerCase() == abbreviation.toLowerCase(),
    );
  }
}

// TODO: Remote bible repository

final asv = Bible.fromJson(jsonDecode(
    '''{"abbreviation":"asv","language":"en","title":"American Standard Version","books":[{"chapters":[31,25,24,26,32,22,24,22,29,32,32,20,18,24,21,16,27,33,38,18,34,24,20,67,34,35,46,22,35,43,55,32,20,31,29,43,36,30,23,23,57,38,34,34,28,34,31,22,33,26],"abbreviation":"GEN","name":"Genesis"},{"chapters":[22,25,22,31,23,30,25,32,35,29,10,51,22,31,27,36,16,27,25,26,36,31,33,18,40,37,21,43,46,38,18,35,23,35,35,38,29,31,43,38],"abbreviation":"EXO","name":"Exodus"},{"chapters":[17,16,17,35,19,30,38,36,24,20,47,8,59,57,33,34,16,30,37,27,24,33,44,23,55,46,34],"abbreviation":"LEV","name":"Leviticus"},{"chapters":[54,34,51,49,31,27,89,26,23,36,35,16,33,45,41,50,13,32,22,29,35,41,30,25,18,65,23,31,40,16,54,42,56,29,34,13],"abbreviation":"NUM","name":"Numbers"},{"chapters":[46,37,29,49,33,25,26,20,29,22,32,32,18,29,23,22,20,22,21,20,23,30,25,22,19,19,26,68,29,20,30,52,29,12],"abbreviation":"DEU","name":"Deuteronomy"},{"chapters":[18,24,17,24,15,27,26,35,27,43,23,24,33,15,63,10,18,28,51,9,45,34,16,33],"abbreviation":"JOS","name":"Joshua"},{"chapters":[36,23,31,24,31,40,25,35,57,18,40,15,25,20,20,31,13,31,30,48,25],"abbreviation":"JDG","name":"Judges"},{"chapters":[22,23,18,22],"abbreviation":"RUT","name":"Ruth"},{"chapters":[28,36,21,22,12,21,17,22,27,27,15,25,23,52,35,23,58,30,24,42,15,23,29,22,44,25,12,25,11,31,13],"abbreviation":"1SA","name":"1 Samuel"},{"chapters":[27,32,39,12,25,23,29,18,13,19,27,31,39,33,37,23,29,33,43,26,22,51,39,25],"abbreviation":"2SA","name":"2 Samuel"},{"chapters":[53,46,28,34,18,38,51,66,28,29,43,33,34,31,34,34,24,46,21,43,29,53],"abbreviation":"1KI","name":"1 Kings"},{"chapters":[18,25,27,44,27,33,20,29,37,36,21,21,25,29,38,20,41,37,37,21,26,20,37,20,30],"abbreviation":"2KI","name":"2 Kings"},{"chapters":[54,55,24,43,26,81,40,40,44,14,47,40,14,17,29,43,27,17,19,8,30,19,32,31,31,32,34,21,30],"abbreviation":"1CH","name":"1 Chronicles"},{"chapters":[17,18,17,22,14,42,22,18,31,19,23,16,22,15,19,14,19,34,11,37,20,12,21,27,28,23,9,27,36,27,21,33,25,33,27,23],"abbreviation":"2CH","name":"2 Chronicles"},{"chapters":[11,70,13,24,17,22,28,36,15,44],"abbreviation":"EZR","name":"Ezra"},{"chapters":[11,20,32,23,19,19,73,18,38,39,36,47,31],"abbreviation":"NEH","name":"Nehemiah"},{"chapters":[22,23,15,17,14,14,10,17,32,3],"abbreviation":"EST","name":"Esther"},{"chapters":[22,13,26,21,27,30,21,22,35,22,20,25,28,22,35,22,16,21,29,29,34,30,17,25,6,14,23,28,25,31,40,22,33,37,16,33,24,41,30,24,34,17],"abbreviation":"JOB","name":"Job"},{"chapters":[6,12,8,8,12,10,17,9,20,18,7,8,6,7,5,11,15,50,14,9,13,31,6,10,22,12,14,9,11,12,24,11,22,22,28,12,40,22,13,17,13,11,5,26,17,11,9,14,20,23,19,9,6,7,23,13,11,11,17,12,8,12,11,10,13,20,7,35,36,5,24,20,28,23,10,12,20,72,13,19,16,8,18,12,13,17,7,18,52,17,16,15,5,23,11,13,12,9,9,5,8,28,22,35,45,48,43,13,31,7,10,10,9,8,18,19,2,29,176,7,8,9,4,8,5,6,5,6,8,8,3,18,3,3,21,26,9,8,24,13,10,7,12,15,21,10,20,14,9,6],"abbreviation":"PSA","name":"Psalms"},{"chapters":[33,22,35,27,23,35,27,36,18,32,31,28,25,35,33,33,28,24,29,30,31,29,35,34,28,28,27,28,27,33,31],"abbreviation":"PRO","name":"Proverbs"},{"chapters":[18,26,22,16,20,12,29,17,18,20,10,14],"abbreviation":"ECC","name":"Ecclesiastes"},{"chapters":[17,17,11,16,16,13,13,14],"abbreviation":"SNG","name":"Song of Songs"},{"chapters":[31,22,26,6,30,13,25,22,21,34,16,6,22,32,9,14,14,7,25,6,17,25,18,23,12,21,13,29,24,33,9,20,24,17,10,22,38,22,8,31,29,25,28,28,25,13,15,22,26,11,23,15,12,17,13,12,21,14,21,22,11,12,19,12,25,24],"abbreviation":"ISA","name":"Isaiah"},{"chapters":[19,37,25,31,31,30,34,22,26,25,23,17,27,22,21,21,27,23,15,18,14,30,40,10,38,24,22,17,32,24,40,44,26,22,19,32,21,28,18,16,18,22,13,30,5,28,7,47,39,46,64,34],"abbreviation":"JER","name":"Jeremiah"},{"chapters":[22,22,66,22,22],"abbreviation":"LAM","name":"Lamentations"},{"chapters":[28,10,27,17,17,14,27,18,11,22,25,28,23,23,8,63,24,32,14,45],"abbreviation":"EZK","name":"Ezekiel"},{"chapters":[21,49,30,37,31,28,28,27,27,21,45,13],"abbreviation":"DAN","name":"Daniel"},{"chapters":[11,23,5,19,15,11,16,14,17,15,12,14,16,9],"abbreviation":"HOS","name":"Hosea"},{"chapters":[20,32,21],"abbreviation":"JOL","name":"Joel"},{"chapters":[15,16,15,13,27,14,17,14,15],"abbreviation":"AMO","name":"Amos"},{"chapters":[21],"abbreviation":"OBA","name":"Obadiah"},{"chapters":[17,10,10,11],"abbreviation":"JON","name":"Jonah"},{"chapters":[16,13,12,13,15,16,20],"abbreviation":"MIC","name":"Micah"},{"chapters":[15,13,19],"abbreviation":"NAM","name":"Nahum"},{"chapters":[17,20,19],"abbreviation":"HAB","name":"Habakkuk"},{"chapters":[18,15,20],"abbreviation":"ZEP","name":"Zephaniah"},{"chapters":[15,23],"abbreviation":"HAG","name":"Haggai"},{"chapters":[21,13,10,14,11,15,14,23,17,12,17,14,9,21],"abbreviation":"ZEC","name":"Zechariah"},{"chapters":[14,17,18,6],"abbreviation":"MAL","name":"Malachi"},{"chapters":[25,23,17,25,48,34,29,34,38,42,30,50,58,36,39,28,27,35,30,34,46,46,39,51,46,75,66,20],"abbreviation":"MAT","name":"Matthew"},{"chapters":[45,28,35,41,43,56,37,38,50,52,33,44,37,72,47,20],"abbreviation":"MRK","name":"Mark"},{"chapters":[80,52,38,44,39,49,50,56,62,42,54,59,35,35,32,31,37,43,48,47,38,71,56,53],"abbreviation":"LUK","name":"Luke"},{"chapters":[51,25,36,54,47,71,53],"abbreviation":"JHN","name":"John"},{"chapters":[26,47,26,37,42,15,60,40,43,48,30,25,52,28,41,40,34,28,41,38,40,30,35,27,27,32,44,31],"abbreviation":"ACT","name":"Acts"},{"chapters":[32,29,31,25,21,23,25,39,33,21,36,21,14,23,33,27],"abbreviation":"ROM","name":"Romans"},{"chapters":[31,16,23,21,13,20,40,13,27,33,34,31,13,40,58,24],"abbreviation":"1CO","name":"1 Corinthians"},{"chapters":[24,17,18,18,21,18,16,24,15,18,33,21,14],"abbreviation":"2CO","name":"2 Corinthians"},{"chapters":[24,21,29,31,26,18],"abbreviation":"GAL","name":"Galatians"},{"chapters":[23,22,21,32,33,24],"abbreviation":"EPH","name":"Ephesians"},{"chapters":[30,30,21,23],"abbreviation":"PHP","name":"Philippians"},{"chapters":[29,23,25,18],"abbreviation":"COL","name":"Colossians"},{"chapters":[10,20,13,18,28],"abbreviation":"1TH","name":"1 Thessalonians"},{"chapters":[12,17,18],"abbreviation":"2TH","name":"2 Thessalonians"},{"chapters":[20,15,16,16,25,21],"abbreviation":"1TI","name":"1 Timothy"},{"chapters":[18,26,17,22],"abbreviation":"2TI","name":"2 Timothy"},{"chapters":[16,15,15],"abbreviation":"TIT","name":"Titus"},{"chapters":[25],"abbreviation":"PHM","name":"Philemon"},{"chapters":[14,18,19,16,14,20,28,13,28,39,40,29,25],"abbreviation":"HEB","name":"Hebrews"},{"chapters":[27,26,18,17,20],"abbreviation":"JAS","name":"James"},{"chapters":[25,25,22,19,14],"abbreviation":"1PE","name":"1 Peter"},{"chapters":[21,22,18],"abbreviation":"2PE","name":"2 Peter"},{"chapters":[10,29,24,21,21],"abbreviation":"1JN","name":"1 John"},{"chapters":[13],"abbreviation":"2JN","name":"2 John"},{"chapters":[14],"abbreviation":"3JN","name":"3 John"},{"chapters":[25],"abbreviation":"JUD","name":"Jude"},{"chapters":[20,29,22,11,14,17,17,13,21,11,19,17,18,20,8,21,18,24,21,15,27,21],"abbreviation":"REV","name":"Revelation"}]}'''));
final kjv = Bible.fromJson(jsonDecode(
    '''{"abbreviation":"kjv","language":"en","title":"King James Version","books":[{"chapters":[31,25,24,26,32,22,24,22,29,32,32,20,18,24,21,16,27,33,38,18,34,24,20,67,34,35,46,22,35,43,55,32,20,31,29,43,36,30,23,23,57,38,34,34,28,34,31,22,33,26],"abbreviation":"GEN","name":"Genesis"},{"chapters":[22,25,22,31,23,30,25,32,35,29,10,51,22,31,27,36,16,27,25,26,36,31,33,18,40,37,21,43,46,38,18,35,23,35,35,38,29,31,43,38],"abbreviation":"EXO","name":"Exodus"},{"chapters":[17,16,17,35,19,30,38,36,24,20,47,8,59,57,33,34,16,30,37,27,24,33,44,23,55,46,34],"abbreviation":"LEV","name":"Leviticus"},{"chapters":[54,34,51,49,31,27,89,26,23,36,35,16,33,45,41,50,13,32,22,29,35,41,30,25,18,65,23,31,40,16,54,42,56,29,34,13],"abbreviation":"NUM","name":"Numbers"},{"chapters":[46,37,29,49,33,25,26,20,29,22,32,32,18,29,23,22,20,22,21,20,23,30,25,22,19,19,26,68,29,20,30,52,29,12],"abbreviation":"DEU","name":"Deuteronomy"},{"chapters":[18,24,17,24,15,27,26,35,27,43,23,24,33,15,63,10,18,28,51,9,45,34,16,33],"abbreviation":"JOS","name":"Joshua"},{"chapters":[36,23,31,24,31,40,25,35,57,18,40,15,25,20,20,31,13,31,30,48,25],"abbreviation":"JDG","name":"Judges"},{"chapters":[22,23,18,22],"abbreviation":"RUT","name":"Ruth"},{"chapters":[28,36,21,22,12,21,17,22,27,27,15,25,23,52,35,23,58,30,24,42,15,23,29,22,44,25,12,25,11,31,13],"abbreviation":"1SA","name":"1 Samuel"},{"chapters":[27,32,39,12,25,23,29,18,13,19,27,31,39,33,37,23,29,33,43,26,22,51,39,25],"abbreviation":"2SA","name":"2 Samuel"},{"chapters":[53,46,28,34,18,38,51,66,28,29,43,33,34,31,34,34,24,46,21,43,29,53],"abbreviation":"1KI","name":"1 Kings"},{"chapters":[18,25,27,44,27,33,20,29,37,36,21,21,25,29,38,20,41,37,37,21,26,20,37,20,30],"abbreviation":"2KI","name":"2 Kings"},{"chapters":[54,55,24,43,26,81,40,40,44,14,47,40,14,17,29,43,27,17,19,8,30,19,32,31,31,32,34,21,30],"abbreviation":"1CH","name":"1 Chronicles"},{"chapters":[17,18,17,22,14,42,22,18,31,19,23,16,22,15,19,14,19,34,11,37,20,12,21,27,28,23,9,27,36,27,21,33,25,33,27,23],"abbreviation":"2CH","name":"2 Chronicles"},{"chapters":[11,70,13,24,17,22,28,36,15,44],"abbreviation":"EZR","name":"Ezra"},{"chapters":[11,20,32,23,19,19,73,18,38,39,36,47,31],"abbreviation":"NEH","name":"Nehemiah"},{"chapters":[22,23,15,17,14,14,10,17,32,3],"abbreviation":"EST","name":"Esther"},{"chapters":[22,13,26,21,27,30,21,22,35,22,20,25,28,22,35,22,16,21,29,29,34,30,17,25,6,14,23,28,25,31,40,22,33,37,16,33,24,41,30,24,34,17],"abbreviation":"JOB","name":"Job"},{"chapters":[6,12,8,8,12,10,17,9,20,18,7,8,6,7,5,11,15,50,14,9,13,31,6,10,22,12,14,9,11,12,24,11,22,22,28,12,40,22,13,17,13,11,5,26,17,11,9,14,20,23,19,9,6,7,23,13,11,11,17,12,8,12,11,10,13,20,7,35,36,5,24,20,28,23,10,12,20,72,13,19,16,8,18,12,13,17,7,18,52,17,16,15,5,23,11,13,12,9,9,5,8,28,22,35,45,48,43,13,31,7,10,10,9,8,18,19,2,29,176,7,8,9,4,8,5,6,5,6,8,8,3,18,3,3,21,26,9,8,24,13,10,7,12,15,21,10,20,14,9,6],"abbreviation":"PSA","name":"Psalms"},{"chapters":[33,22,35,27,23,35,27,36,18,32,31,28,25,35,33,33,28,24,29,30,31,29,35,34,28,28,27,28,27,33,31],"abbreviation":"PRO","name":"Proverbs"},{"chapters":[18,26,22,16,20,12,29,17,18,20,10,14],"abbreviation":"ECC","name":"Ecclesiastes"},{"chapters":[17,17,11,16,16,13,13,14],"abbreviation":"SNG","name":"Song of Solomon"},{"chapters":[31,22,26,6,30,13,25,22,21,34,16,6,22,32,9,14,14,7,25,6,17,25,18,23,12,21,13,29,24,33,9,20,24,17,10,22,38,22,8,31,29,25,28,28,25,13,15,22,26,11,23,15,12,17,13,12,21,14,21,22,11,12,19,12,25,24],"abbreviation":"ISA","name":"Isaiah"},{"chapters":[19,37,25,31,31,30,34,22,26,25,23,17,27,22,21,21,27,23,15,18,14,30,40,10,38,24,22,17,32,24,40,44,26,22,19,32,21,28,18,16,18,22,13,30,5,28,7,47,39,46,64,34],"abbreviation":"JER","name":"Jeremiah"},{"chapters":[22,22,66,22,22],"abbreviation":"LAM","name":"Lamentations"},{"chapters":[28,10,27,17,17,14,27,18,11,22,25,28,23,23,8,63,24,32,14,49,32,31,49,27,17,21,36,26,21,26,18,32,33,31,15,38,28,23,29,49,26,20,27,31,25,24,23,35],"abbreviation":"EZK","name":"Ezekiel"},{"chapters":[21,49,30,37,31,28,28,27,27,21,45,13],"abbreviation":"DAN","name":"Daniel"},{"chapters":[11,23,5,19,15,11,16,14,17,15,12,14,16,9],"abbreviation":"HOS","name":"Hosea"},{"chapters":[20,32,21],"abbreviation":"JOL","name":"Joel"},{"chapters":[15,16,15,13,27,14,17,14,15],"abbreviation":"AMO","name":"Amos"},{"chapters":[21],"abbreviation":"OBA","name":"Obadiah"},{"chapters":[17,10,10,11],"abbreviation":"JON","name":"Jonah"},{"chapters":[16,13,12,13,15,16,20],"abbreviation":"MIC","name":"Micah"},{"chapters":[15,13,19],"abbreviation":"NAM","name":"Nahum"},{"chapters":[17,20,19],"abbreviation":"HAB","name":"Habakkuk"},{"chapters":[18,15,20],"abbreviation":"ZEP","name":"Zephaniah"},{"chapters":[15,23],"abbreviation":"HAG","name":"Haggai"},{"chapters":[21,13,10,14,11,15,14,23,17,12,17,14,9,21],"abbreviation":"ZEC","name":"Zechariah"},{"chapters":[14,17,18,6],"abbreviation":"MAL","name":"Malachi"},{"chapters":[25,23,17,25,48,34,29,34,38,42,30,50,58,36,39,28,27,35,30,34,46,46,39,51,46,75,66,20],"abbreviation":"MAT","name":"Matthew"},{"chapters":[45,28,35,40,43,56,37,38,50,52,33,44,37,72,47,20],"abbreviation":"MRK","name":"Mark"},{"chapters":[80,52,38,44,39,49,50,56,62,42,54,59,35,35,32,31,37,43,48,47,38,71,56,53],"abbreviation":"LUK","name":"Luke"},{"chapters":[51,25,36,54,47,71,53,59,41,42,57,50,38,31,27,33,26,40,42,31,25],"abbreviation":"JHN","name":"John"},{"chapters":[26,47,26,37,42,15,60,40,43,48,30,25,52,28,41,40,34,28,41,38,40,30,35,27,27,32,44,31],"abbreviation":"ACT","name":"Acts"},{"chapters":[32,29,31,25,21,23,25,39,33,21,36,21,14,23,33,27],"abbreviation":"ROM","name":"Romans"},{"chapters":[31,16,23,21,13,20,40,13,27,33,34,31,13,40,58,24],"abbreviation":"1CO","name":"1 Corinthians"},{"chapters":[24,17,18,18,21,18,16,24,15,18,33,21,14],"abbreviation":"2CO","name":"2 Corinthians"},{"chapters":[24,21,29,31,26,18],"abbreviation":"GAL","name":"Galatians"},{"chapters":[23,22,21,32,33,24],"abbreviation":"EPH","name":"Ephesians"},{"chapters":[30,30,21,23],"abbreviation":"PHP","name":"Philippians"},{"chapters":[29,23,25,18],"abbreviation":"COL","name":"Colossians"},{"chapters":[10,20,13,18,28],"abbreviation":"1TH","name":"1 Thessalonians"},{"chapters":[12,17,18],"abbreviation":"2TH","name":"2 Thessalonians"},{"chapters":[20,15,16,16,25,21],"abbreviation":"1TI","name":"1 Timothy"},{"chapters":[18,26,17,22],"abbreviation":"2TI","name":"2 Timothy"},{"chapters":[16,15,15],"abbreviation":"TIT","name":"Titus"},{"chapters":[25],"abbreviation":"PHM","name":"Philemon"},{"chapters":[14,18,19,16,14,20,28,13,28,39,40,29,25],"abbreviation":"HEB","name":"Hebrews"},{"chapters":[27,26,18,17,20],"abbreviation":"JAS","name":"James"},{"chapters":[25,25,22,19,14],"abbreviation":"1PE","name":"1 Peter"},{"chapters":[21,22,18],"abbreviation":"2PE","name":"2 Peter"},{"chapters":[10,29,24,21,21],"abbreviation":"1JN","name":"1 John"},{"chapters":[13],"abbreviation":"2JN","name":"2 John"},{"chapters":[14],"abbreviation":"3JN","name":"3 John"},{"chapters":[25],"abbreviation":"JUD","name":"Jude"},{"chapters":[20,29,22,11,14,17,17,13,21,11,19,17,18,20,8,21,18,24,21,15,27,21],"abbreviation":"REV","name":"Revelation"}]}'''));
final kjva = Bible.fromJson(jsonDecode('''{
  "abbreviation": "kjva",
  "language": "en",
  "title": "King James Version + Apocrypha",
  "books": [
    { "chapters": [0], "abbreviation": "FRT", "name": "Preface" },
    {
      "chapters": [
        31, 25, 24, 26, 32, 22, 24, 22, 29, 32, 32, 20, 18, 24, 21, 16, 27, 33,
        38, 18, 34, 24, 20, 67, 34, 35, 46, 22, 35, 43, 55, 32, 20, 31, 29, 43,
        36, 30, 23, 23, 57, 38, 34, 34, 28, 34, 31, 22, 33, 26
      ],
      "abbreviation": "GEN",
      "name": "Genesis"
    },
    {
      "chapters": [
        22, 25, 22, 31, 23, 30, 25, 32, 35, 29, 10, 51, 22, 31, 27, 36, 16, 27,
        25, 26, 36, 31, 33, 18, 40, 37, 21, 43, 46, 38, 18, 35, 23, 35, 35, 38,
        29, 31, 43, 38
      ],
      "abbreviation": "EXO",
      "name": "Exodus"
    },
    {
      "chapters": [
        17, 16, 17, 35, 19, 30, 38, 36, 24, 20, 47, 8, 59, 57, 33, 34, 16, 30,
        37, 27, 24, 33, 44, 23, 55, 46, 34
      ],
      "abbreviation": "LEV",
      "name": "Leviticus"
    },
    {
      "chapters": [
        54, 34, 51, 49, 31, 27, 89, 26, 23, 36, 35, 16, 33, 45, 41, 50, 13, 32,
        22, 29, 35, 41, 30, 25, 18, 65, 23, 31, 40, 16, 54, 42, 56, 29, 34, 13
      ],
      "abbreviation": "NUM",
      "name": "Numbers"
    },
    {
      "chapters": [
        46, 37, 29, 49, 33, 25, 26, 20, 29, 22, 32, 32, 18, 29, 23, 22, 20, 22,
        21, 20, 23, 30, 25, 22, 19, 19, 26, 68, 29, 20, 30, 52, 29, 12
      ],
      "abbreviation": "DEU",
      "name": "Deuteronomy"
    },
    {
      "chapters": [
        18, 24, 17, 24, 15, 27, 26, 35, 27, 43, 23, 24, 33, 15, 63, 10, 18, 28,
        51, 9, 45, 34, 16, 33
      ],
      "abbreviation": "JOS",
      "name": "Joshua"
    },
    {
      "chapters": [
        36, 23, 31, 24, 31, 40, 25, 35, 57, 18, 40, 15, 25, 20, 20, 31, 13, 31,
        30, 48, 25
      ],
      "abbreviation": "JDG",
      "name": "Judges"
    },
    { "chapters": [22, 23, 18, 22], "abbreviation": "RUT", "name": "Ruth" },
    {
      "chapters": [
        28, 36, 21, 22, 12, 21, 17, 22, 27, 27, 15, 25, 23, 52, 35, 23, 58, 30,
        24, 42, 15, 23, 29, 22, 44, 25, 12, 25, 11, 31, 13
      ],
      "abbreviation": "1SA",
      "name": "1 Samuel"
    },
    {
      "chapters": [
        27, 32, 39, 12, 25, 23, 29, 18, 13, 19, 27, 31, 39, 33, 37, 23, 29, 33,
        43, 26, 22, 51, 39, 25
      ],
      "abbreviation": "2SA",
      "name": "2 Samuel"
    },
    {
      "chapters": [
        53, 46, 28, 34, 18, 38, 51, 66, 28, 29, 43, 33, 34, 31, 34, 34, 24, 46,
        21, 43, 29, 53
      ],
      "abbreviation": "1KI",
      "name": "1 Kings"
    },
    {
      "chapters": [
        18, 25, 27, 44, 27, 33, 20, 29, 37, 36, 21, 21, 25, 29, 38, 20, 41, 37,
        37, 21, 26, 20, 37, 20, 30
      ],
      "abbreviation": "2KI",
      "name": "2 Kings"
    },
    {
      "chapters": [
        54, 55, 24, 43, 26, 81, 40, 40, 44, 14, 47, 40, 14, 17, 29, 43, 27, 17,
        19, 8, 30, 19, 32, 31, 31, 32, 34, 21, 30
      ],
      "abbreviation": "1CH",
      "name": "1 Chronicles"
    },
    {
      "chapters": [
        17, 18, 17, 22, 14, 42, 22, 18, 31, 19, 23, 16, 22, 15, 19, 14, 19, 34,
        11, 37, 20, 12, 21, 27, 28, 23, 9, 27, 36, 27, 21, 33, 25, 33, 27, 23
      ],
      "abbreviation": "2CH",
      "name": "2 Chronicles"
    },
    {
      "chapters": [11, 70, 13, 24, 17, 22, 28, 36, 15, 44],
      "abbreviation": "EZR",
      "name": "Ezra"
    },
    {
      "chapters": [11, 20, 32, 23, 19, 19, 73, 18, 38, 39, 36, 47, 31],
      "abbreviation": "NEH",
      "name": "Nehemiah"
    },
    {
      "chapters": [22, 23, 15, 17, 14, 14, 10, 17, 32, 3],
      "abbreviation": "EST",
      "name": "Esther"
    },
    {
      "chapters": [
        22, 13, 26, 21, 27, 30, 21, 22, 35, 22, 20, 25, 28, 22, 35, 22, 16, 21,
        29, 29, 34, 30, 17, 25, 6, 14, 23, 28, 25, 31, 40, 22, 33, 37, 16, 33,
        24, 41, 30, 24, 34, 17
      ],
      "abbreviation": "JOB",
      "name": "Job"
    },
    {
      "chapters": [
        6, 12, 8, 8, 12, 10, 17, 9, 20, 18, 7, 8, 6, 7, 5, 11, 15, 50, 14, 9,
        13, 31, 6, 10, 22, 12, 14, 9, 11, 12, 24, 11, 22, 22, 28, 12, 40, 22,
        13, 17, 13, 11, 5, 26, 17, 11, 9, 14, 20, 23, 19, 9, 6, 7, 23, 13, 11,
        11, 17, 12, 8, 12, 11, 10, 13, 20, 7, 35, 36, 5, 24, 20, 28, 23, 10, 12,
        20, 72, 13, 19, 16, 8, 18, 12, 13, 17, 7, 18, 52, 17, 16, 15, 5, 23, 11,
        13, 12, 9, 9, 5, 8, 28, 22, 35, 45, 48, 43, 13, 31, 7, 10, 10, 9, 8, 18,
        19, 2, 29, 176, 7, 8, 9, 4, 8, 5, 6, 5, 6, 8, 8, 3, 18, 3, 3, 21, 26, 9,
        8, 24, 13, 10, 7, 12, 15, 21, 10, 20, 14, 9, 6
      ],
      "abbreviation": "PSA",
      "name": "Psalms"
    },
    {
      "chapters": [
        33, 22, 35, 27, 23, 35, 27, 36, 18, 32, 31, 28, 25, 35, 33, 33, 28, 24,
        29, 30, 31, 29, 35, 34, 28, 28, 27, 28, 27, 33, 31
      ],
      "abbreviation": "PRO",
      "name": "Proverbs"
    },
    {
      "chapters": [18, 26, 22, 16, 20, 12, 29, 17, 18, 20, 10, 14],
      "abbreviation": "ECC",
      "name": "Ecclesiastes"
    },
    {
      "chapters": [17, 17, 11, 16, 16, 13, 13, 14],
      "abbreviation": "SNG",
      "name": "Song of Solomon"
    },
    {
      "chapters": [
        31, 22, 26, 6, 30, 13, 25, 22, 21, 34, 16, 6, 22, 32, 9, 14, 14, 7, 25,
        6, 17, 25, 18, 23, 12, 21, 13, 29, 24, 33, 9, 20, 24, 17, 10, 22, 38,
        22, 8, 31, 29, 25, 28, 28, 25, 13, 15, 22, 26, 11, 23, 15, 12, 17, 13,
        12, 21, 14, 21, 22, 11, 12, 19, 12, 25, 24
      ],
      "abbreviation": "ISA",
      "name": "Isaiah"
    },
    {
      "chapters": [
        19, 37, 25, 31, 31, 30, 34, 22, 26, 25, 23, 17, 27, 22, 21, 21, 27, 23,
        15, 18, 14, 30, 40, 10, 38, 24, 22, 17, 32, 24, 40, 44, 26, 22, 19, 32,
        21, 28, 18, 16, 18, 22, 13, 30, 5, 28, 7, 47, 39, 46, 64, 34
      ],
      "abbreviation": "JER",
      "name": "Jeremiah"
    },
    {
      "chapters": [22, 22, 66, 22, 22],
      "abbreviation": "LAM",
      "name": "Lamentations"
    },
    {
      "chapters": [
        28, 10, 27, 17, 17, 14, 27, 18, 11, 22, 25, 28, 23, 23, 8, 63, 24, 32,
        14, 49, 32, 31, 49, 27, 17, 21, 36, 26, 21, 26, 18, 32, 33, 31, 15, 38,
        28, 23, 29, 49, 26, 20, 27, 31, 25, 24, 23, 35
      ],
      "abbreviation": "EZK",
      "name": "Ezekiel"
    },
    {
      "chapters": [21, 49, 30, 37, 31, 28, 28, 27, 27, 21, 45, 13],
      "abbreviation": "DAN",
      "name": "Daniel"
    },
    {
      "chapters": [11, 23, 5, 19, 15, 11, 16, 14, 17, 15, 12, 14, 16, 9],
      "abbreviation": "HOS",
      "name": "Hosea"
    },
    { "chapters": [20, 32, 21], "abbreviation": "JOL", "name": "Joel" },
    {
      "chapters": [15, 16, 15, 13, 27, 14, 17, 14, 15],
      "abbreviation": "AMO",
      "name": "Amos"
    },
    { "chapters": [21], "abbreviation": "OBA", "name": "Obadiah" },
    { "chapters": [17, 10, 10, 11], "abbreviation": "JON", "name": "Jonah" },
    {
      "chapters": [16, 13, 12, 13, 15, 16, 20],
      "abbreviation": "MIC",
      "name": "Micah"
    },
    { "chapters": [15, 13, 19], "abbreviation": "NAM", "name": "Nahum" },
    { "chapters": [17, 20, 19], "abbreviation": "HAB", "name": "Habakkuk" },
    { "chapters": [18, 15, 20], "abbreviation": "ZEP", "name": "Zephaniah" },
    { "chapters": [15, 23], "abbreviation": "HAG", "name": "Haggai" },
    {
      "chapters": [21, 13, 10, 14, 11, 15, 14, 23, 17, 12, 17, 14, 9, 21],
      "abbreviation": "ZEC",
      "name": "Zechariah"
    },
    { "chapters": [14, 17, 18, 6], "abbreviation": "MAL", "name": "Malachi" },
    {
      "chapters": [22, 14, 17, 21, 22, 17, 18, 21, 6, 12, 19, 22, 18, 15],
      "abbreviation": "TOB",
      "name": "Tobit"
    },
    {
      "chapters": [
        16, 28, 10, 15, 24, 21, 32, 36, 14, 23, 23, 20, 20, 19, 13, 25
      ],
      "abbreviation": "JDT",
      "name": "Judith"
    },
    {
      "chapters": [10, 12, 6, 18, 19, 16, 24],
      "abbreviation": "ESG",
      "name": "Esther (Greek)"
    },
    {
      "chapters": [
        16, 24, 19, 20, 23, 25, 30, 21, 18, 21, 26, 27, 19, 31, 19, 29, 21, 25,
        22
      ],
      "abbreviation": "WIS",
      "name": "Wisdom"
    },
    {
      "chapters": [
        30, 18, 31, 31, 15, 37, 36, 19, 18, 31, 34, 18, 26, 27, 20, 30, 32, 33,
        30, 32, 28, 27, 28, 34, 26, 29, 30, 26, 28, 25, 31, 24, 31, 26, 20, 26,
        31, 34, 35, 30, 24, 25, 33, 23, 26, 20, 25, 25, 16, 29, 30
      ],
      "abbreviation": "SIR",
      "name": "Sirach"
    },
    {
      "chapters": [22, 35, 37, 37, 9, 73],
      "abbreviation": "BAR",
      "name": "Baruch"
    },
    { "chapters": [68], "abbreviation": "S3Y", "name": "Azariah" },
    { "chapters": [64], "abbreviation": "SUS", "name": "Susanna" },
    { "chapters": [42], "abbreviation": "BEL", "name": "Bel" },
    {
      "chapters": [
        64, 70, 60, 61, 68, 63, 50, 32, 73, 89, 74, 53, 53, 49, 41, 24
      ],
      "abbreviation": "1MA",
      "name": "1 Maccabees"
    },
    {
      "chapters": [36, 32, 40, 50, 27, 31, 42, 36, 29, 38, 38, 45, 26, 46, 39],
      "abbreviation": "2MA",
      "name": "2 Maccabees"
    },
    {
      "chapters": [58, 30, 24, 63, 73, 34, 15, 96, 55],
      "abbreviation": "1ES",
      "name": "1 Esdras"
    },
    { "chapters": [15], "abbreviation": "MAN", "name": "Manasseh" },
    {
      "chapters": [
        40, 48, 36, 52, 56, 59, 70, 63, 47, 59, 46, 51, 58, 48, 63, 78
      ],
      "abbreviation": "2ES",
      "name": "2 Esdras"
    },
    {
      "chapters": [
        25, 23, 17, 25, 48, 34, 29, 34, 38, 42, 30, 50, 58, 36, 39, 28, 27, 35,
        30, 34, 46, 46, 39, 51, 46, 75, 66, 20
      ],
      "abbreviation": "MAT",
      "name": "Matthew"
    },
    {
      "chapters": [
        45, 28, 35, 40, 43, 56, 37, 38, 50, 52, 33, 44, 37, 72, 47, 20
      ],
      "abbreviation": "MRK",
      "name": "Mark"
    },
    {
      "chapters": [
        80, 52, 38, 44, 39, 49, 50, 56, 62, 42, 54, 59, 35, 35, 32, 31, 37, 43,
        48, 47, 38, 71, 56, 53
      ],
      "abbreviation": "LUK",
      "name": "Luke"
    },
    {
      "chapters": [
        51, 25, 36, 54, 47, 71, 53, 59, 41, 42, 57, 50, 38, 31, 27, 33, 26, 40,
        42, 31, 25
      ],
      "abbreviation": "JHN",
      "name": "John"
    },
    {
      "chapters": [
        26, 47, 26, 37, 42, 15, 60, 40, 43, 48, 30, 25, 52, 28, 41, 40, 34, 28,
        41, 38, 40, 30, 35, 27, 27, 32, 44, 31
      ],
      "abbreviation": "ACT",
      "name": "Acts"
    },
    {
      "chapters": [
        32, 29, 31, 25, 21, 23, 25, 39, 33, 21, 36, 21, 14, 23, 33, 27
      ],
      "abbreviation": "ROM",
      "name": "Romans"
    },
    {
      "chapters": [
        31, 16, 23, 21, 13, 20, 40, 13, 27, 33, 34, 31, 13, 40, 58, 24
      ],
      "abbreviation": "1CO",
      "name": "1 Corinthians"
    },
    {
      "chapters": [24, 17, 18, 18, 21, 18, 16, 24, 15, 18, 33, 21, 14],
      "abbreviation": "2CO",
      "name": "2 Corinthians"
    },
    {
      "chapters": [24, 21, 29, 31, 26, 18],
      "abbreviation": "GAL",
      "name": "Galatians"
    },
    {
      "chapters": [23, 22, 21, 32, 33, 24],
      "abbreviation": "EPH",
      "name": "Ephesians"
    },
    {
      "chapters": [30, 30, 21, 23],
      "abbreviation": "PHP",
      "name": "Philippians"
    },
    {
      "chapters": [29, 23, 25, 18],
      "abbreviation": "COL",
      "name": "Colossians"
    },
    {
      "chapters": [10, 20, 13, 18, 28],
      "abbreviation": "1TH",
      "name": "1 Thessalonians"
    },
    {
      "chapters": [12, 17, 18],
      "abbreviation": "2TH",
      "name": "2 Thessalonians"
    },
    {
      "chapters": [20, 15, 16, 16, 25, 21],
      "abbreviation": "1TI",
      "name": "1 Timothy"
    },
    {
      "chapters": [18, 26, 17, 22],
      "abbreviation": "2TI",
      "name": "2 Timothy"
    },
    { "chapters": [16, 15, 15], "abbreviation": "TIT", "name": "Titus" },
    { "chapters": [25], "abbreviation": "PHM", "name": "Philemon" },
    {
      "chapters": [14, 18, 19, 16, 14, 20, 28, 13, 28, 39, 40, 29, 25],
      "abbreviation": "HEB",
      "name": "Hebrews"
    },
    {
      "chapters": [27, 26, 18, 17, 20],
      "abbreviation": "JAS",
      "name": "James"
    },
    {
      "chapters": [25, 25, 22, 19, 14],
      "abbreviation": "1PE",
      "name": "1 Peter"
    },
    { "chapters": [21, 22, 18], "abbreviation": "2PE", "name": "2 Peter" },
    {
      "chapters": [10, 29, 24, 21, 21],
      "abbreviation": "1JN",
      "name": "1 John"
    },
    { "chapters": [13], "abbreviation": "2JN", "name": "2 John" },
    { "chapters": [14], "abbreviation": "3JN", "name": "3 John" },
    { "chapters": [25], "abbreviation": "JUD", "name": "Jude" },
    {
      "chapters": [
        20, 29, 22, 11, 14, 17, 17, 13, 21, 11, 19, 17, 18, 20, 8, 21, 18, 24,
        21, 15, 27, 21
      ],
      "abbreviation": "REV",
      "name": "Revelation"
    }
  ]
}
'''));
