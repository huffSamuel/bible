import 'package:usfm/usfm.dart' as usfm;

import 'domain/meta_book.dart';

class BookBuilder extends usfm.NodeVisitor {
  String? _name;
  final List<MetaChapter> _chapters = [];
  int _currentVerse = 0;

  String? _currentMarker;

  MetaBook build(String fileName, List<usfm.Node> nodes) {
    final order = fileName.split('-').first;
    _name = null;
    _currentVerse = 0;
    _chapters.clear();
    _currentMarker = null;

    for (final node in nodes) {
      node.accept(this);
    }

    _chapters.add(MetaChapter(
      verses: _currentVerse,
    ));

    return MetaBook(
      order: int.parse(order),
      title: _name!,
      chapters: List.from(_chapters),
    );
  }

  @override
  void visitMarkerAfter(usfm.Node node) {
    // NOP
  }

  @override
  bool visitMarkerBefore(usfm.Node node) {
    _currentMarker ??= node.marker;

    switch (node.marker) {
      case 'h':
        _name = node.children!.single.text!.trim();
        return false;
      case 'c':
        
        // todo: add chapter
        if (_currentVerse > 0) {
          _chapters.add(MetaChapter(verses: _currentVerse));
        }

        _currentVerse = 0;
        return true;
      case 'v':
        _currentVerse++;
        return false;
      default:
        return true;
    }
  }

  @override
  void visitText(usfm.Node node) {
    // NOOP
  }
}
