import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/app_shell.dart';
import 'src/common/ioc.dart';
import 'src/features/core/data/app_theme.dart';
import 'src/features/core/data/theme.dart';
import 'src/features/core/presentation/eager_initialize.dart';
import 'src/features/reading_streak/data/reading_streak_service.dart';
import 'src/features/startup/data/first_launch_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  await ioc<FirstLaunchService>().init();
  await ioc<ReadingStreakService>().init();

  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({
    super.key,
  });

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

Color randomColor() =>
    Color((math.Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1.0);

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(appThemeModeProvider);
    final colorScheme = ref.watch(appColorSchemeProvider);

    return MaterialApp(
      title: 'Salt & Light',
      debugShowCheckedModeBanner: false,
      themeMode: mode,
      theme: light(colorScheme),
      darkTheme: dark(colorScheme),
      home: EagerInitialization(child: AppShell()),
    );
  }
}
