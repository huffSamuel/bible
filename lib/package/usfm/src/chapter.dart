import '../usfm.dart';

class Chapter<T> {
  Span? sectionHeading;
  String title = '';
  String number = '';
  final List<T> paragraphs = [];

  Chapter._();

  static Chapter<LazyParagraph> lazy() {
    return Chapter<LazyParagraph>._();
  }

  static Chapter<Paragraph> eager() {
    return Chapter<Paragraph>._();
  }
}
