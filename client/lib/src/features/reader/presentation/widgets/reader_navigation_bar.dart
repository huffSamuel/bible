import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'next_chapter_button.dart';
import 'previous_chapter_button.dart';
import 'select_book_button.dart';

class ReaderNavigationBar extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // canNext
    // canPrevious

    final theme = Theme.of(context);

    return Container(
      color: theme.colorScheme.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: const SelectBookButton(),
          ),
          PreviousChapterButton(),
          NextChapterButton(),
        ],
      ),
    );
  }
}
