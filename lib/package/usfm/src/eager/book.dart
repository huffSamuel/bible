import 'dart:convert';

import '../error/unhandled_marker_error.dart';
import '../matchers.dart';
import '../span.dart';
import '../verse.dart';
import '../chapter.dart';
import 'paragraph.dart';

class Book {
  String header = '';
  String id = '';
  List<Chapter<Paragraph>> chapters = [];

  @override
  String toString() {
    return chapters.map((x) => x.toString()).join('\r\n');
  }
}

// TODO: USFM Theme Extension
// This needs themes for paragraphs and characters
// With specifics broken out by type. See .css for a usfm bible for examples
// https://github.com/ubsicap/usfm/tree/master/sty

// Book parseBook(String contents) {
//   final ls = LineSplitter();

//   final book = Book();
//   final lines = ls.convert(contents);

//   Chapter<Paragraph>? currentChapter;
//   Paragraph? currentParagraph;

//   final matchers = [
//     ...paragraphPatterns,
//     ...subChapterPatterns,
//   ];

//   for (int i = 0; i < lines.length; ++i) {
//     bool isMatched = false;

//     for (int j = 0; j < matchers.length && !isMatched; ++j) {
//       final match = matchers[j].firstMatch(lines[i].trim());

//       if (match == null) {
//         continue;
//       }

//       isMatched = true;

//       switch (match[1]) {
//         case 'v':
//           currentParagraph!.verses.add(parseLine(match[2]!));
//           break;
//         case 'p':
//           if (currentParagraph != null) {
//             currentChapter!.paragraphs.add(currentParagraph);
//           }

//           currentParagraph = Paragraph();
//           break;
//         case 'q':
//           if (currentParagraph != null) {
//             currentChapter!.paragraphs.add(currentParagraph);
//           }

//           currentParagraph = Paragraph(
//             style: 'indent ${match[2]}',
//           );
//           break;
//         case 'c':
//           if (currentChapter != null) {
//             book.chapters.add(currentChapter);
//           }

//           currentChapter = Chapter.eager();
//           break;
//         case 'b':
//           // TODO: Add a blank line to the chapte via style.
//           break;
//         case 'd':
//           currentChapter!.title = match[2]!;
//           break;
//         case 'mt':
//           // TODO: Set main title. groups[2] has the level
//           break;
//         case 'h':
//           book.header = match[2]!;
//           break;
//         case 'id':
//           book.id = match[2]!;
//           break;
//         case 'toc':
//           // match[3] is the level
//           // TODO: Set the table of contents properties
//           break;

//         case 's':
//           currentChapter!.sectionHeading = Span(
//             match[1]!, 
//             '',
//             children: parseSpans(match[3]!),
//           );
//           // groups[2] has the level
//           // TODO: Section heading
//           break;
//         default:
//           throw UnhandledMarkerError(marker: match[1]!);
//       }
//     }
//   }

//   if (currentParagraph != null) {
//     currentChapter!.paragraphs.add(currentParagraph);
//   }

//   if (currentChapter != null) {
//     book.chapters.add(currentChapter);
//   }

//   return book;
// }
