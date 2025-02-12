// import 'dart:io';

// import 'package:bible/package/usfm/usfm.dart';
// import 'package:flutter_test/flutter_test.dart';

// void main() {
//   test('should parse all lines', () {
//     final d = Directory('assets/kjv');
//     final books = d.listSync().whereType<File>();

//     for (var book in books) {
//       final lazy = parseLazy(book.readAsStringSync());
//       for (var chapter in lazy.chapters) {
//         for (var paragraph in chapter.paragraphs) {
//           for (var line in paragraph.lines) {
//             try {
//               parseLine(line);
//             } on Error catch (err) {
//               throw ParseVerseFailedError(
//                 innerError: err,
//                 location: ParseVerseFailedLocation(
//                     book: book.path, chapter: chapter.number, verse: '?'),
//               );
//             }
//           }
//         }
//       }
//     }
//   });
// }

// class ParseVerseFailedError extends Error {
//   final Error innerError;
//   final ParseVerseFailedLocation location;

//   ParseVerseFailedError({
//     required this.innerError,
//     required this.location,
//   });

//   @override
//   String toString() {
//     return 'Failed to parse verse at $location';
//   }
// }

// class ParseVerseFailedLocation {
//   final String location;

//   ParseVerseFailedLocation({
//     required String book,
//     required String chapter,
//     required String verse,
//   }) : location = '$book.$chapter.$verse';

//   @override
//   String toString() {
//     return location;
//   }
// }
