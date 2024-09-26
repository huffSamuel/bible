import 'package:flutter/widgets.dart';

extension NavigatorStateExtension on NavigatorState {
  NavigatorState? get parent =>
      context.findAncestorStateOfType<NavigatorState>();
}
