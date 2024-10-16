import 'dart:collection';

import 'package:bible/providers/reading_state_provider.dart';
import 'package:flutter/material.dart';

class SelectionProvider {
  SelectionProvider(
    this.context,
    ReadingStateProvider readingStateProvider,
  ) {
    // TODO: Consider designing the UI so the user cannot move to another chapter/book
    // while any verses are selected.
    readingStateProvider.addListener(_updateLocation);
  }
  final BuildContext context;

  PersistentBottomSheetController? _sheetController;
  final List<String> _selected = [];

  UnmodifiableListView<String> get selected => UnmodifiableListView(_selected);

  void _updateLocation() {
    _selected.clear();
  }

  bool isSelected(String verse) {
    return _selected.contains(verse);
  }

  bool toggle(String verse) {
    if (_selected.isEmpty) {
      return false;
    }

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

  void _updateSheetState() {
    if (_selected.isNotEmpty && _sheetController == null) {
      _sheetController = showBottomSheet(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
        ),
        context: context,
        builder: (context) => Container(
          width: double.infinity,
          height: 400,
          child: Center(child: Text('verse options'),)
        )
      );
    } else if (_selected.isEmpty) {
      _sheetController?.close();
      _sheetController = null;
    }
  }
}

/*
      TODO: 
        - Display bottom sheet when any verse selected
        - Hide bottom sheet when no verses selected
        - Notes, highlighting, sharing, etc (Repository, Service, Provider)
    */