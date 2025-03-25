// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:objectbox/objectbox.dart' as _i1034;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../features/core/data/app_theme_service.dart' as _i260;
import '../features/reader/data/providers/reader_text.dart' as _i647;
import '../features/startup/data/first_launch_service.dart' as _i605;
import '../features/wip/select_version/data/version_repository.dart' as _i176;
import '../features/wip/select_version/domain/bible_version.dart' as _i440;
import '../features/wip/theme/data/theme_provider.dart' as _i749;
import '../features/wip/theme/data/theme_repository.dart' as _i25;
import 'data/object_box.dart' as _i798;
import 'ioc.dart' as _i319;
import 'service/file_system_service.dart' as _i1055;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.factory<_i1055.FileSystemService>(() => _i1055.FileSystemService());
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    await gh.factoryAsync<_i798.ObjectBox>(
      () => registerModule.objectBox,
      preResolve: true,
    );
    gh.factory<_i605.FirstLaunchService>(() => _i605.FirstLaunchService());
    gh.factory<_i1034.Box<_i440.MetaBible>>(
        () => registerModule.versionBox(gh<_i798.ObjectBox>()));
    gh.factory<_i260.AppThemeModeService>(() => _i260.AppThemeModeService(
        sharedPreferences: gh<_i460.SharedPreferences>()));
    gh.factory<_i25.ThemeRepository>(
        () => _i25.ThemeRepository(prefs: gh<_i460.SharedPreferences>()));
    gh.factory<_i176.VersionRepository>(
        () => _i176.VersionRepository(box: gh<_i1034.Box<_i440.MetaBible>>()));
    gh.factory<_i647.TextRepository>(() => _i647.TextRepository(
        fileSystemService: gh<_i1055.FileSystemService>()));
    gh.factory<_i749.ThemeProvider>(
        () => _i749.ThemeProvider(repository: gh<_i25.ThemeRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i319.RegisterModule {}
