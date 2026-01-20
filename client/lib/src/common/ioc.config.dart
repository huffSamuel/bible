// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../features/core/data/app_theme_service.dart' as _i260;
import '../features/reader/data/bible_repository.dart' as _i769;
import '../features/reader/data/providers/reader_text.dart' as _i862;
import '../features/reading_streak/data/reading_streak_repository.dart'
    as _i360;
import '../features/reading_streak/data/reading_streak_service.dart' as _i125;
import '../features/settings/data/settings_service.dart' as _i239;
import '../features/startup/data/first_launch_service.dart' as _i605;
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
    gh.factory<_i769.LocalBibleRepository>(() => _i769.LocalBibleRepository());
    gh.factory<_i360.ReadingStreakRepository>(
        () => _i360.ReadingStreakRepository());
    gh.factory<_i1055.FileSystemService>(() => _i1055.FileSystemService());
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    await gh.factoryAsync<_i798.ObjectBox>(
      () => registerModule.objectBox,
      preResolve: true,
    );
    await gh.factoryAsync<_i239.SettingsService>(
      () => _i239.SettingsService.create(gh<_i798.ObjectBox>()),
      preResolve: true,
    );
    await gh.factoryAsync<_i605.FirstLaunchService>(
      () => _i605.FirstLaunchService.create(gh<_i798.ObjectBox>()),
      preResolve: true,
    );
    await gh.factoryAsync<_i125.ReadingStreakService>(
      () =>
          _i125.ReadingStreakService.crate(gh<_i360.ReadingStreakRepository>()),
      preResolve: true,
    );
    gh.factory<_i260.AppThemeModeService>(() => _i260.AppThemeModeService(
        sharedPreferences: gh<_i460.SharedPreferences>()));
    gh.factory<_i25.ThemeRepository>(
        () => _i25.ThemeRepository(prefs: gh<_i460.SharedPreferences>()));
    gh.factory<_i769.CurrentBibleRepository>(() => _i769.CurrentBibleRepository(
          sharedPreferences: gh<_i460.SharedPreferences>(),
          bibleRepository: gh<_i769.LocalBibleRepository>(),
        ));
    gh.factory<_i862.TextRepository>(() => _i862.TextRepository(
        fileSystemService: gh<_i1055.FileSystemService>()));
    gh.factory<_i749.ThemeProvider>(
        () => _i749.ThemeProvider(repository: gh<_i25.ThemeRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i319.RegisterModule {}
