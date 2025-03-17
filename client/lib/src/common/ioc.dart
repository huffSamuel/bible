import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:objectbox/objectbox.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/wip/select_version/domain/bible_version.dart';
import 'data/object_box.dart';
import 'ioc.config.dart';

final ioc = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: true, // default
  asExtension: true, // default
)
Future<void> configureDependencies() => ioc.init();

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @preResolve
  Future<ObjectBox> get objectBox => ObjectBox.create();

  Box<MetaBible> versionBox(ObjectBox objectBox) => objectBox.versionBox;
}
