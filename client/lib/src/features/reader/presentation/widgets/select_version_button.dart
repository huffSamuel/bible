import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/build_context_extension.dart';
import '../../../../core/common/providers/current_bible.dart';
import '../../../version/presentation/select_version_screen.dart';

class SelectVersionButton extends ConsumerWidget {
  const SelectVersionButton({super.key});

  void _onPressed(BuildContext context) {
    Navigator.of(
      context.root,
    ).push(MaterialPageRoute(builder: (_) => SelectVersionScreen()));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bible = ref.watch(currentBibleProvider);

    return FilledButton.tonal(
      onPressed: () => _onPressed(context),
      child: Text(bible?.abbreviation.toUpperCase() ?? ''),
    );
  }
}
