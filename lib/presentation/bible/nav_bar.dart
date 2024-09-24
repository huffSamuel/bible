import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

class MyBottomNavigationBar extends StatefulWidget {
  final ScrollController controller;

  const MyBottomNavigationBar({super.key, required this.controller});

  @override
  State<MyBottomNavigationBar> createState() => _MyBottomNavigationBarState();
}

const kPreferredSize = 76.0;

class _MyBottomNavigationBarState extends State<MyBottomNavigationBar>
    with SingleTickerProviderStateMixin {
  final curve = Curves.easeOut;
  final duration = Duration(milliseconds: 200);

  late AnimationController controller;

  Color color = Colors.red;

  double _size = 1;
  double? _u;
  double? _d = 0;

  @override
  void initState() {
    controller = AnimationController(vsync: this);

    widget.controller.addListener(() {
      // 2 states,
      // 1 - If we're scrolling down naturally from the top
      //    This needs to collapse the widgets smoothly over the course of 76 pixels
      // 2 - If we've scrolled up at any point then start scrolling down again
      //    This needs to collapse the widget smoothly over the course of 76 pixels
      //    OR snap down if scrolling stops
      if (widget.controller.position.outOfRange) {
        setState(() {
          _size = 1;
        });
        return;
      }

      if (widget.controller.position.userScrollDirection ==
          ScrollDirection.reverse) {
        _u = null;
        _d ??= widget.controller.offset;

        setState(() {
          // This needs to approach 0, so 76 - offset
          var delta =
              clampDouble(widget.controller.offset - _d!, 0, kPreferredSize);
          var curr = kPreferredSize - delta;
          _size = curr / kPreferredSize;
        });
      }
      // 1 state
      // If we're scrolling up after scrolling down at any point this needs to
      // expand the widget smoothly over the course of 76 pixels
      // OR snap if scrolling stop
      else {
        _u ??= widget.controller.offset;
        _d = null;

        setState(() {
          var delta =
              clampDouble(_u! - widget.controller.offset, 0, kPreferredSize);
          var curr = kPreferredSize - delta;
          _size = 1.0 - (curr / kPreferredSize);
        });
        // We're scrolling up, initiate the listener timeout for snapping and
        // begin tracking the distance up from reverse root offset
      }
    });
    super.initState();
  }

  int reverseBits(int n, int bitSize) {
    int reversed = 0;
    for (int i = 0; i < bitSize; i++) {
      reversed <<= 1;
      if ((n & (1 << i)) != 0) {
        reversed |= 1;
      }
    }
    return reversed;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: lerpDouble(0, kPreferredSize, _size),
          color: Color(reverseBits(color.value, color.value.bitLength)),
        ),
        Container(
          height: 45,
          color: color,
        )
      ],
    );
  }
}
