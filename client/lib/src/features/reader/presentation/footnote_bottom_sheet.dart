import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:usfm_flutter/usfm_flutter.dart';

class FootnoteBottomSheet extends ConsumerStatefulWidget {
  final VoidCallback onDismiss;
  final Footnote footnote;

  const FootnoteBottomSheet({
    super.key,
    required this.onDismiss,
    required this.footnote,
  });

  @override
  ConsumerState<FootnoteBottomSheet> createState() =>
      _FootnoteBottomSheetState();
}

class _FootnoteBottomSheetState extends ConsumerState<FootnoteBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: 300,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(Icons.close),
                onPressed: widget.onDismiss,
              ),
            ),
            Divider(),
            // TODO: This needs to render the reference in BOLD
            // TODO: This needs to render the full content as USFM
            Text(widget.footnote.node.textContent),
          ],
        ),
      ),
    );
  }
}
