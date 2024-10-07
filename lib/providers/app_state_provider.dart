import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

final appStateProvider =
    ChangeNotifierProvider(create: (_) => AppStateProvider());

class AppStateProvider with ChangeNotifier, DiagnosticableTreeMixin {
  int _tab = 1;
  ThemeMode _themeMode = ThemeMode.light;

  int get tab => _tab;
  ThemeMode get themeMode => _themeMode;

  void selectTab(int tab) {
    _tab = tab;
    notifyListeners();
  }

  void setThemeMode(ThemeMode themeMode) {
    _themeMode = themeMode;
    notifyListeners();
  }

  /// Makes `Counter` readable inside the devtools by listing all of its properties
  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('tab', tab));
  }
}
