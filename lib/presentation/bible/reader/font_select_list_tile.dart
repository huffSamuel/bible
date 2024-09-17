import 'package:flutter/material.dart';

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

    // TODO: Download fonts and apply them
    return IconButton.filled(
      icon: const Icon(Icons.download),
      onPressed: () {},
      style: FilledButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
      ),
    );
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
          ),
      onTap: onTap,
      subtitle: _subtitle(),
      trailing: _trailing(context),
    );
  }
}
