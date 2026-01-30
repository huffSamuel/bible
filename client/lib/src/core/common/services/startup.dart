import 'package:bible/src/common/ioc.dart';

abstract class Startup {
  Future<void> init();

  static Future<void> startup() async {
    final startups = ioc.findAll<Startup>(
      instantiateLazySingletons: true
    );

    for(final startup in startups) {
      await startup.init();
    }
  }
}