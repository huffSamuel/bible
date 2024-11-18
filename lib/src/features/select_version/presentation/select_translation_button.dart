import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../bible/reader/data/reader_state_provider.dart';
import 'select_translation_view.dart';

class SelectTranslationButton extends StatelessWidget {
  const SelectTranslationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      label: Text(
        context.watch<ReadingStateProvider>().bible!.abbreviation.toUpperCase(),
        style: TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      icon: Icon(LineAwesomeIcons.book_solid),
      onPressed: () {
        showSelectTranslationDialog(context);
      },
    );
  }
}
