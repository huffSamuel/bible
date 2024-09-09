import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:string_scanner/string_scanner.dart';

class ParserContext {
  final StringScanner scanner;
  final List<InlineSpan> spans = [];

  ParserContext({required this.scanner});
}

String character(String pattern) => pattern + r' (.*)' + pattern + r'\*';
String paragraph(String pattern) => r'^' + pattern + r' (.*)$';
String divisions(String pattern) => pattern + r'(\d*)';

class Pattern {
  // Titles, headings, and labels
  static RegExp majorTitle = RegExp(paragraph(divisions(r'\\mt')));
  static RegExp majorTitleAtEnd = RegExp(paragraph(divisions(r'\\mte')));
  static RegExp majorSectionHeading = RegExp(paragraph(divisions(r'\\ms')));
  static RegExp majorSectionReference = RegExp(paragraph(r'\\mr'));
  static RegExp sectionHeading = RegExp(paragraph(divisions(r'\\s')));
  static RegExp sectionReferenceRange = RegExp(paragraph(r'\\sr'));
  static RegExp parallelReference = RegExp(paragraph(r'\\r'));
  static RegExp descriptiveTitle = RegExp(paragraph(r'\\d'));
  static RegExp speakerIdentification = RegExp(paragraph(r'\\sp'));
  static RegExp semanticDivision = RegExp(divisions(r'\\sd'));

  // Chapter
  static RegExp chapterNumber = RegExp(divisions(r'\\c '));
  static RegExp alternateChapterNumber = RegExp(r'\\ca (\d+)\\ca\*');
  static RegExp chapterLabel = RegExp(paragraph(r'\\cl'));
  static RegExp publishedChapterCharacter = RegExp(paragraph(r'\\cp'));
  static RegExp chapterDescription = RegExp(paragraph(r'\\cd'));
  static RegExp verseNumber = RegExp(paragraph('r\\v (\d+)'));
  static RegExp alternateVerseNumber = RegExp(r'\\va (\d+)\va\*');
  static RegExp publishedVerseCharacter = RegExp(r'\\vp (.*)\\vp\*');

  // Paragraphs
  static RegExp normalParagraph = RegExp(r'\\p(.*)');
  static RegExp marginParagraph = RegExp(r'\\m(.*)');
  static RegExp epistleParagraph = RegExp(r'\\po (.*)');
  static RegExp rightAlignedParagraph = RegExp(r'\\pr( .*)');
  static RegExp epistleClosure = RegExp(r'\\cls (.*)');
  static RegExp embeddedTextOpening = RegExp(r'\\pmo( .*)');
  static RegExp embeddedTextParagraph = RegExp(r'\\pm( .*)');
  static RegExp embeddedTextClosing = RegExp(r'\\pmc( .*)');
  static RegExp embeddedTextRefrain = RegExp(r'\\pmr( .*)');
  static RegExp indentedParagraph = RegExp(r'\\pi(\d+)( .*)');
  static RegExp indentedFlushLeftParagraph = RegExp(r'\\mi( .*)');
  static RegExp noBreak = RegExp(r'\\nb');
  static RegExp centeredParagraph = RegExp(r'\\pc( .*)');
  static RegExp indentedParagraphWithHangingIndent = RegExp(r'\\ph(\d+)( .*)');
  static RegExp blankLine = RegExp(r'\\b');

  static RegExp inlineQuotationReference = RegExp(character('\\rq'));

  static RegExp wordlist = RegExp(r'\\\+?w (.*?)\|(.*?)\\\+?w\*');
  static RegExp add = RegExp(r'\\add (.*?)\\add\*');
  static RegExp footnote = RegExp(r'\\f(.*)\\f\*');
  static RegExp verseText = RegExp(r'\\v (\d+\s+)');
  static RegExp dietyName = RegExp(r'\\nd (.*)\\nd\*');

  static RegExp text = RegExp(r'([\s\w,.!?;:])+');
}

class VerseParser {
  List<InlineSpan> parse(Verse verse) {
    final spans = <InlineSpan>[];

    try {
      var scanner = StringScanner(verse.text);

      while (!scanner.isDone) {
        if (scanner.scan(' ')) {
          spans.add(TextSpan(text: ' '));
        } else if (scanner.scan(RegExp(r'[¶]* '))) {
          // Discard
        } else if (scanner.scan(Pattern.text)) {
          final match = scanner.lastMatch![0]!;
          spans.add(TextSpan(text: match));
        } else if (scanner.scan(Pattern.wordlist)) {
          final word = scanner.lastMatch![1]!;
          final directives = scanner.lastMatch![2]!;
          spans.add(TextSpan(text: word));
        } else if (scanner.scan(Pattern.add)) {
          final word = scanner.lastMatch![1]!;

          spans.add(TextSpan(
            text: word,
            style: TextStyle(decoration: TextDecoration.underline),
          ));
        } else if (scanner.scan(Pattern.footnote)) {
          // TODO: Support footnotes
        } else if (scanner.scan(Pattern.dietyName)) {
          // Can contain a word
          String word = '';
          List<InlineSpan> children = [];

          final inner = scanner.lastMatch![1]!;
          if (Pattern.wordlist.hasMatch(inner)) {
            final match = Pattern.wordlist.firstMatch(scanner.lastMatch![1]!);
            children.add(TextSpan(text: match![1]!));
          } else {
            word = inner;
          }

          spans.add(TextSpan(
            text: word,
            children: children,
          ));
        } else {
          scanner.scan(RegExp('.*'));
          final match = scanner.lastMatch![0]!;

          if (Pattern.footnote.hasMatch(match)) {
            // TODO: Support footnotes
            spans.add(TextSpan(text: match.replaceFirst(Pattern.footnote, '')));
          } else {
            spans.add(TextSpan(text: match));
          }

          scanner.expectDone();
        }
      }
    } catch (err) {
      print(err);
      throw err;
    }

    return spans;
  }
}

class Verse {
  final String number;
  final String text;

  Verse({required this.number, required this.text});
}
