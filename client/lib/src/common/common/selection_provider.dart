import 'dart:collection';

import 'package:bible/src/common/common/shared/bottom_sheet_content.dart';
import 'package:bible/src/common/common/shared/separated_row.dart';
import 'package:bible/src/features/deprecated/reader/data/reader_state_provider.dart';
import 'package:flutter/material.dart';

class SelectionProvider with ChangeNotifier {
  SelectionProvider(
    this.context,
    ReadingStateProvider readingStateProvider,
  ) {
    readingStateProvider.addListener(_updateLocation);
  }
  final BuildContext context;

  PersistentBottomSheetController? _sheetController;
  final List<String> _selected = [];
  bool get anySelected => _selected.isNotEmpty;

  UnmodifiableListView<String> get selected => UnmodifiableListView(_selected);

  void _updateLocation() {
    _selected.clear();
  }

  bool isSelected(String verse) {
    return _selected.contains(verse);
  }

  bool toggle(String verse) {
    if (_selected.contains(verse)) {
      _selected.remove(verse);
    } else {
      _selected.add(verse);
    }

    _updateSheetState();

    return true;
  }

  void select(String verse) {
    _selected.add(verse);

    _updateSheetState();
  }

// TODO: Move this out of the provider
  void _updateSheetState() {
    if (_selected.isNotEmpty && _sheetController == null) {
      _sheetController = showBottomSheet(
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
        ),
        context: context,
        builder: (context) => VerseBottomSheet(),
        
      );
    } else if (_selected.isEmpty) {
      _sheetController?.close();
      _sheetController = null;
    }

    notifyListeners();
  }
}

class VerseBottomSheet extends StatelessWidget {
  const VerseBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomSheetContent(
      child: SizedBox(
        width: double.infinity,
        height: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selected verses',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            ),
            const SizedBox(height: 8.0),
            SeparatedRow(
              separatorBuilder: (c) => SizedBox(width: 8),
              children: [
                Highlighter(color: Colors.red),
                Highlighter(color: Colors.blue),
              ],
            ),
            SeparatedRow(
              separatorBuilder: (c) => SizedBox(width: 8),
              children: [
                TextButton(
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      )
                    )
                  ),
                  child: Column(children: [
                    Icon(Icons.share),
                    const SizedBox(height: 8),
                    Text('Share')
                  ]),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Highlighter extends StatelessWidget {
  final Color color;
  final double size;

  const Highlighter({
    super.key,
    required this.color,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
/*
      TODO: 
        - Display bottom sheet when any verse selected
        - Hide bottom sheet when no verses selected
        - Notes, highlighting, sharing, etc (Repository, Service, Provider)
    */