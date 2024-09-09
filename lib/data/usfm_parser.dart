import 'dart:convert';

import 'package:bible/data/book_parser.dart';
import 'package:bible/data/verse_parser.dart';
import 'package:flutter/services.dart';

class Book {
  final List<Chapter> chapters;

  Book({
    required this.chapters,
  });
}

class Chapter {
  final String number;
  final List<Paragraph> paragraphs;

  Chapter({required this.number, List<Paragraph>? paragraphs})
      : paragraphs = paragraphs ?? [];
}

class Paragraph {
  final List<Verse> verses;

  Paragraph({List<Verse>? verses}) : verses = verses ?? [];
}
