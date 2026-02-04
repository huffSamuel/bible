import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/core/ioc.dart';
import 'src/core/common/services/startup.dart';
import 'src/core/presentation/app_shell.dart';
import 'src/core/presentation/widgets/dialog_manager.dart';
import 'src/core/util/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();
  await Startup.startup();

  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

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
    return MaterialApp(
      title: 'Salt & Light',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: light(null),
      darkTheme: dark(null),
      home: DialogManager(child: AppShell()),
    );
  }
}
