import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/book.dart';
import 'book_filter.dart';
import 'current_bible.dart';

part 'filtered_books.g.dart';

@riverpod
List<Book> filteredBooks(Ref ref) {
  final bible = ref.watch(currentBibleProvider);
  final filter = ref.watch(bookFilterProvider);

  return bible.books
      .where((x) => x.name.toLowerCase().contains(filter.toLowerCase())).toList();
}