import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import 'select_translation_view.dart';

class SelectTranslationButton extends StatelessWidget {
  const SelectTranslationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      label: Text(
        'KJV',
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
