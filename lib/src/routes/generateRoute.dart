import 'package:flutter/material.dart';

import '../features/bible/bible_view.dart';
import '../features/settings/presentation/settings_view.dart';
import '../features/wip/home_view.dart';
import '../features/wip/my_church.dart';
import 'routes.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  Widget view = switch (settings.name) {
    Routes.bible => BibleView(),
    Routes.church => MyChurchView(),
    Routes.home => HomeView(),
    Routes.settings => SettingsView(),
    _ => Container()
  };

  return MaterialPageRoute(builder: (context) => view);
}
