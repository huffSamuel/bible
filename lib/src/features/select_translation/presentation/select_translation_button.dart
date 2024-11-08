import 'package:bible/src/common/common/reading_state_provider.dart';
import 'package:bible/src/features/select_translation/presentation/select_translation_view.dart';
import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:provider/provider.dart';

class SelectTranslationButton extends StatelessWidget {
  const SelectTranslationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      label: Text(
        context.watch<ReadingStateProvider>().translation.toUpperCase(),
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
