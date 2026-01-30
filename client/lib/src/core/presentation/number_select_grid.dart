import 'package:bible/src/common/common/callback.dart';
import 'package:flutter/material.dart';

class NumberSelectGrid extends StatelessWidget {
  final Callback<int> onSelected;
  final int max;

  const NumberSelectGrid({super.key, required this.onSelected, required this.max});

  @override
  Widget build(BuildContext context) {
    final spacing = 6;

    final maxWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = ((maxWidth - spacing) / (52 + spacing)).floor();

    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 6.0,
        mainAxisSpacing: 6.0,
      ),
      itemCount: max,
      itemBuilder: (context, index) => _NumberSelectButton(
        child: Text(index.toString()),
        onTap: () => onSelected(index),
      ),
    );
  }
}

class _NumberSelectButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const _NumberSelectButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
        child: child,
      ),
    );
  }
}

/*
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3, // number of items in each row
    mainAxisSpacing: 8.0, // spacing between rows
    crossAxisSpacing: 8.0, // spacing between columns
  ),
  padding: EdgeInsets.all(8.0), // padding around the grid
  itemCount: items.length, // total number of items
  itemBuilder: (context, index) {
    return Container(
      color: Colors.blue, // color of grid items
      child: Center(
        child: Text(
          items[index],
          style: TextStyle(fontSize: 18.0, color: Colors.white),
        ),
      ),
    );
  },
)
*/
