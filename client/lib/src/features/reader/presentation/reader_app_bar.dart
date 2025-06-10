import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/providers/current_bible.dart';
import 'reader_settings_bottom_sheet.dart';
import 'select_translation_dialog.dart';

class ReaderAppBar extends ConsumerWidget {
  const ReaderAppBar({super.key});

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
      floating: true,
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
    );
  }
}
