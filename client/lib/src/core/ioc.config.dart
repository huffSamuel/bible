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

import '../features_/reading_streak/data/reading_streak_repository.dart'
    as _i534;
import '../features_/wip/theme/data/theme_provider.dart' as _i872;
import '../features_/wip/theme/data/theme_repository.dart' as _i100;
import 'common/services/asset_manifest_service.dart' as _i893;
import 'common/services/dialog_service.dart' as _i731;
import 'ioc.dart' as _i319;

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
    gh.factory<_i974.Logger>(() => registerModule.logger);
    gh.factory<_i534.ReadingStreakRepository>(
      () => _i534.ReadingStreakRepository(),
    );
    gh.singleton<_i731.DialogService>(() => _i731.DialogService());
    gh.lazySingleton<_i893.AssetManifestService>(
      () => _i893.AssetManifestService(),
    );
    gh.factory<_i100.ThemeRepository>(
      () => _i100.ThemeRepository(prefs: gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i872.ThemeProvider>(
      () => _i872.ThemeProvider(repository: gh<_i100.ThemeRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i319.RegisterModule {}
