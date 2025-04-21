import '../../core/presentation/number_grid.dart';
import '../data/providers/current_chapter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> showVerseNavigationDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (_) => ReaderVerseNavigationDialog(),
  );
}

class ReaderVerseNavigationDialog extends ConsumerWidget {
  void Function(int) _selectVerse(BuildContext context) {
    // TODO: Get reader controller from context

    return (v) {
      print('Select verse: $v');

      Navigator.of(context).pop();
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapter = ref.watch(currentChapterProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Verse'),
        actions: [
          IconButton(
            icon: Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
        surfaceTintColor: Colors.transparent,
        forceMaterialTransparency: true,
      ),
      body: NumberGrid(
        onSelected: _selectVerse(context),
        maxValue: chapter ?? 0,
      ),
    );
  }
}
