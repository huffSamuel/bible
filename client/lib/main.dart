import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/features/core/presentation/app_shell.dart';
import 'src/common/ioc.dart';
import 'src/features/core/data/app_theme.dart';
import 'src/features/core/data/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({
    super.key,
  });

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
  }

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
      home: AppShell(),
    );
  }
}
