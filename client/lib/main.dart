import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'src/app_shell.dart';
import 'src/common/ioc.dart';
import 'src/features/core/data/app_theme.dart';
import 'src/features/core/presentation/eager_initialize.dart';
import 'src/features/startup/data/first_launch_service.dart';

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
    final light = ThemeData.light();
    final dark = ThemeData.dark();

    final mode = ref.watch(appThemeModeProvider);

    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      themeMode: mode,
      theme: light.copyWith(
        textTheme: GoogleFonts.montserratTextTheme(light.textTheme),
      ),
      darkTheme: dark.copyWith(
        textTheme: GoogleFonts.montserratTextTheme(dark.textTheme),
      ),
      home: EagerInitialization(child: AppShell()),
    );
  }
}
