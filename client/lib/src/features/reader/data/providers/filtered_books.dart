import 'package:bible/src/features/reader/data/providers/book_filter.dart';
import 'package:bible/src/features/reader/data/providers/current_bible.dart';
import 'package:bible/src/features/reader/domain/book.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filtered_books.g.dart';

@riverpod
List<Book> filteredBooks(Ref ref) {
  final bible = ref.watch(currentBibleProvider);
  final filter = ref.watch(bookFilterProvider);

  return bible.books
      .where((x) => x.name.toLowerCase().contains(filter.toLowerCase())).toList();
}