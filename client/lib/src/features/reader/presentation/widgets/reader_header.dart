import 'package:flutter/material.dart';

import 'reader_settings_button.dart';
import 'select_version_button.dart';

class ReaderHeader extends StatelessWidget {
  const ReaderHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      forceMaterialTransparency: true,
      // surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      automaticallyImplyActions: false,
      snap: true,
      floating: true,
      actions: [
        const SelectVersionButton(),
        const ReaderSettingsButton(),
      ],
    );
  }
}