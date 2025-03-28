import 'package:bible/src/features/reader/data/providers/current_bible.dart';
import 'package:bible/src/features/reader/presentation/select_translation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'reader_settings_bottom_sheet.dart';

class ReaderAppBar extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentBible = ref.watch(currentBibleProvider);
    final visualDensity = Theme.of(context).visualDensity;
    final constraints = BoxConstraints(
        minWidth: kMinInteractiveDimension,
        minHeight: kMinInteractiveDimension);
    final effectiveButtonSize = visualDensity.effectiveConstraints(constraints);

    return SliverAppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      forceMaterialTransparency: true,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      snap: true,
      actions: [
        SizedBox(
          height: effectiveButtonSize.minHeight,
          child: FilledButton.tonal(
            onPressed: () => showSelectTranslationDialog(context),
            child: Text(currentBible.abbreviation.toUpperCase()),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(
          onPressed: () => showReaderSettingsBottomSheet(context),
          icon: const Icon(
            Icons.text_fields_rounded,
          ),
        ),
        const SizedBox(width: 8.0),
      ],
      floating: true,
    );
  }
}
