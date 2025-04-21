import 'package:flutter/material.dart';

const _chapterTargetSize = 52;

class NumberGrid extends StatelessWidget {
  final void Function(int) onSelected;
  final int maxValue;

  const NumberGrid({
    required this.onSelected,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    final spacing = 6;

    final width = MediaQuery.of(context).size.width;
    final count = ((width - spacing) / (_chapterTargetSize + spacing)).floor();

    return GridView.count(
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 6.0,
      mainAxisSpacing: 6.0,
      crossAxisCount: count,
      shrinkWrap: true,
      children: [
        for (var i = 1; i < maxValue; ++i)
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
              onPressed: () => onSelected(i),
              child: Text(
                i.toString(),
              ),
            ),
          ),
      ],
    );
  }
}
