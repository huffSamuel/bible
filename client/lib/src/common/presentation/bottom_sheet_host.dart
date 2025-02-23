import 'package:bible/src/features/deprecated/reader/data/reader_state_provider.dart';
import 'package:bible/src/common/common/selection_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BottomSheetHost extends StatelessWidget {
  final Widget child;

  const BottomSheetHost({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangeNotifierProvider(
        create: (context) => SelectionProvider(
          context,
          context.read<ReadingStateProvider>(),
        ),
        child: child,
      ),
    );
  }
}
