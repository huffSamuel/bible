import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ChapterGrid extends StatelessWidget {
  final void Function(int) onChapterSelected;
  final int chapters;

  const ChapterGrid({
    super.key,
    required this.onChapterSelected,
    required this.chapters,
  });

  @override
  Widget build(BuildContext context) {
    final tapTargetWidth = 76;
    final spacing = 6;

    final width = MediaQuery.of(context).size.width;
    final count = ((width - spacing) / (tapTargetWidth + spacing)).floor();

    return GridView.count(
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 6.0,
      mainAxisSpacing: 6.0,
      crossAxisCount: count,
      shrinkWrap: true,
      children: [
        for (var i = 0; i < chapters; ++i)
          AspectRatio(
            aspectRatio: 1,
            child: FilledButton.tonal(
              style: FilledButton.styleFrom(
                backgroundColor:
                    Theme.of(context).colorScheme.surfaceContainerHigh,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              onPressed: () {
                onChapterSelected(i);
              },
              child: Text(
                (i + 1).toString(),
              ),
            ),
          ),
      ],
    );
  }
}
