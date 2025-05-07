import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

extension NavigatorStateExtension on NavigatorState {
  NavigatorState? get parent =>
      context.findAncestorStateOfType<NavigatorState>();

  Future<T?> pushView<T>(Widget view) => push(
        MaterialPageRoute(
          builder: (c) => view,
        ),
      );
}
