import 'package:bible/src/features/reader/data/providers/current_chapter.dart';
import 'package:bible/src/features/reader/data/providers/reader_text.dart';
import 'package:bible/src/features/reader/presentation/reader_navigation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<bool> readerPredicate(BuildContext context, WidgetRef ref) async {
  final readerText = ref.read(readerTextProvider);

  if (readerText.hasValue && readerText.value != null) {
    return Future.value(true);
  }

  final dialogResult = await showReaderNavigationDialog(context);

  return dialogResult ?? false;
}