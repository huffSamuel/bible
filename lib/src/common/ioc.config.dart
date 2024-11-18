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

import '../features/bible/translations/data/bible_repository.dart' as _i1068;
import '../features/select_version/domain/bible_version.dart' as _i633;
import 'data/object_box.dart' as _i798;
import 'ioc.dart' as _i319;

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
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    await gh.factoryAsync<_i798.ObjectBox>(
      () => registerModule.objectBox,
      preResolve: true,
    );
    gh.factory<_i1034.Box<_i633.BibleVersion>>(
        () => registerModule.versionBox(gh<_i798.ObjectBox>()));
    gh.singleton<_i1068.BibleRepository>(() => _i1068.BibleRepository(
          box: gh<_i1034.Box<_i633.BibleVersion>>(),
          prefs: gh<_i460.SharedPreferences>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i319.RegisterModule {}
