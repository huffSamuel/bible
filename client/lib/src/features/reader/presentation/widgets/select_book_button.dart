import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../logic/current_book.dart';

class SelectBookButton extends ConsumerWidget {
  const SelectBookButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var book = ref.watch(currentBookProvider);
    final theme = Theme.of(context);

    String label = book?.name != null ? book!.name : '';

    return TextButton(
      onPressed: () {},
      child: DefaultTextStyle.merge(
        style: theme.textTheme.bodyLarge,
        child: Text(label),
      )
    );
  }

}