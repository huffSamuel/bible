// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../core/common/services/asset_manifest_service.dart' as _i734;
import '../core/presentation/widgets/dialog_manager.dart' as _i310;
import '../features_/core/data/app_theme_service.dart' as _i1016;
import '../features_/reader/data/bible_repository.dart' as _i153;
import '../features_/reader/data/providers/reader_text.dart' as _i328;
import '../features_/reading_streak/data/reading_streak_repository.dart'
    as _i534;
import '../features_/reading_streak/data/reading_streak_service.dart' as _i286;
import '../features_/settings/data/settings_service.dart' as _i553;
import '../features_/startup/data/first_launch_service.dart' as _i116;
import '../features_/wip/theme/data/theme_provider.dart' as _i872;
import '../features_/wip/theme/data/theme_repository.dart' as _i100;
import 'data/object_box.dart' as _i798;
import 'ioc.dart' as _i319;
import 'service/file_system_service.dart' as _i1055;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    await gh.factoryAsync<_i798.ObjectBox>(
      () => registerModule.objectBox,
      preResolve: true,
    );
    gh.factory<_i974.Logger>(() => registerModule.logger);
    gh.factory<_i1055.FileSystemService>(() => _i1055.FileSystemService());
    gh.factory<_i153.LocalBibleRepository>(() => _i153.LocalBibleRepository());
    gh.factory<_i534.ReadingStreakRepository>(
      () => _i534.ReadingStreakRepository(),
    );
    gh.singleton<_i310.DialogService>(() => _i310.DialogService());
    gh.lazySingleton<_i734.AssetManifestService>(
      () => _i734.AssetManifestService(),
    );
    await gh.factoryAsync<_i553.SettingsService>(
      () => _i553.SettingsService.create(gh<_i798.ObjectBox>()),
      preResolve: true,
    );
    await gh.factoryAsync<_i116.FirstLaunchService>(
      () => _i116.FirstLaunchService.create(gh<_i798.ObjectBox>()),
      preResolve: true,
    );
    gh.factory<_i1016.AppThemeModeService>(
      () => _i1016.AppThemeModeService(
        sharedPreferences: gh<_i460.SharedPreferences>(),
      ),
    );
    gh.factory<_i100.ThemeRepository>(
      () => _i100.ThemeRepository(prefs: gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i153.CurrentBibleRepository>(
      () => _i153.CurrentBibleRepository(
        sharedPreferences: gh<_i460.SharedPreferences>(),
        bibleRepository: gh<_i153.LocalBibleRepository>(),
      ),
    );
    gh.factory<_i328.TextRepository>(
      () => _i328.TextRepository(
        fileSystemService: gh<_i1055.FileSystemService>(),
      ),
    );
    gh.factoryAsync<_i286.ReadingStreakService>(
      () =>
          _i286.ReadingStreakService.crate(gh<_i534.ReadingStreakRepository>()),
    );
    gh.factory<_i872.ThemeProvider>(
      () => _i872.ThemeProvider(repository: gh<_i100.ThemeRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i319.RegisterModule {}
