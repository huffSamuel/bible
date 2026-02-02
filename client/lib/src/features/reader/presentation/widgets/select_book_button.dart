import 'package:bible/src/core/common/providers/current_chapter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/build_context_extension.dart';
import '../../../../core/common/providers/current_book.dart';
import '../select_location_screen.dart';

class SelectBookButton extends ConsumerWidget {
  const SelectBookButton({super.key});

  void _onPressed(BuildContext context) {
    Navigator.of(
      context.root,
    ).push(MaterialPageRoute(builder: (_) => SelectLocationScreen()));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var book = ref.watch(currentBookProvider);
    var chapterIndex = ref.watch(currentChapterIndexProvider);

    final theme = Theme.of(context);

    String label = book?.name != null && chapterIndex.hasValue && chapterIndex.value != null ? '${book!.name} ${chapterIndex.value! + 1}' : '';

    return TextButton(
      onPressed: () => _onPressed(context),
      child: DefaultTextStyle.merge(
        style: theme.textTheme.bodyLarge,
        child: Text(label),
      ),
    );
  }
}
