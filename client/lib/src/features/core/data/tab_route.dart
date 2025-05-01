import 'package:flutter/widgets.dart';

import '../domain/theme_mode.dart';

class TabRoute {
  final Widget Function(ScrollController?) view;
  final IconData iconData;
  final String title;
  final AppThemeMode appThemeMode;

  TabRoute({
    required this.view,
    required this.iconData,
    required this.title,
    this.appThemeMode = AppThemeMode.app,
  });
}
