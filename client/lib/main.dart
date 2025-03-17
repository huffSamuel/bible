import 'package:bible/src/features/core/data/app_theme.dart';
import 'package:bible/src/features/core/presentation/eager_initialize.dart';
import 'package:bible/src/features/startup/data/first_launch_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/common/ioc.dart';
import 'src/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  // TODO: This should be called under the SplashService
  await ioc<FirstLaunchService>().maybeInit();

  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({
    super.key,
  });

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      themeMode: ref.watch(appThemeProvider).mode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: EagerInitialization(child: AppShell()),
    );
  }
}
