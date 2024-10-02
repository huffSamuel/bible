import 'package:flutter/material.dart';

import '../../../../data/extensions/brightness_extension.dart';
import '../../../theme/colors.dart';

class FontSelectListTile extends StatelessWidget {
  final String fontFamily;
  final bool selected;
  final bool available;
  final VoidCallback onTap;

  const FontSelectListTile({
    super.key,
    required this.fontFamily,
    required this.onTap,
    this.selected = false,
    this.available = true,
  });

  Widget? _trailing(BuildContext context) {
    if (selected) {
      return const Icon(Icons.check);
    }

    if (available) {
      return null;
    }

    return Icon(Icons.download);
  }

  Widget? _subtitle() {
    if (available) {
      return const Text(
        'The quick brown fox jumps over the lazy dog',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(fontFamily),
      subtitleTextStyle: DefaultTextStyle.of(context).style.copyWith(
            fontFamily: fontFamily,
            color: Theme.of(context).brightness.map(
                  dark: notQuiteWhite,
                  light: notQuiteBlack,
                ),
          ),
      onTap: onTap,
      subtitle: _subtitle(),
      trailing: _trailing(context),
    );
  }
}
