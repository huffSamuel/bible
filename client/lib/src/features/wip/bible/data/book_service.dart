// import '../../../common/service/text_service.dart';
// import '../domain/translation.dart';


// class BookService {
//   final textService = TextService();

//   List<String> _segments(Translation translation, String bookId) =>
//       [translation.code, '$bookId.usfm'];

//   Future<bool> has(Translation translation, String bookId) async =>
//       await textService.has(_segments(translation, bookId));

//   Future<String> get(Translation translation, String bookId) async =>
//       await textService.get(_segments(translation, bookId));
// }

// class ChapterService {
//   final textService = TextService();

//   List<String> _segments(Translation translation, String bookId, int chapter) =>
//       [translation.code, '${bookId}_$chapter.usfm'];

//   Future<bool> has(Translation translation, String bookId, int chapter) async =>
//       await textService.has(_segments(translation, bookId, chapter));

//   Future<String> get(
//           Translation translation, String bookId, int chapter) async =>
//       await textService.get(_segments(translation, bookId, chapter));
// }
