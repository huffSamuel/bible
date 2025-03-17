import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'book_filter.g.dart';

@riverpod
class BookFilter extends _$BookFilter {
  @override
  String build() {
    return '';
  }

  void clear() {
    state = '';
  }

  void filter(String filter) {
    state = filter;
  }
} 
