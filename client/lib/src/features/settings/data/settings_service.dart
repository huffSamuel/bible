import 'package:injectable/injectable.dart';

import '../../../../objectbox.g.dart';
import '../../../common/data/object_box.dart';
import '../../core/data/async_init_service.dart';
import '../../core/domain/feature_flag.dart';
import 'observable_setting.dart';

class Settings {
  static String hideNavigationOnScroll = 'hide_navigation_on_scroll';
}

final _featureFlags = <Setting>[
  Setting(
    name: Settings.hideNavigationOnScroll,
    enabled: false,
  ),
];

@injectable
@preResolve
@singleton
class SettingsService extends AsyncInitService {
  final _flagMemo = <String, ObservableFeatureFlag>{};

  @factoryMethod
  static Future<SettingsService> create(ObjectBox database) async {
    final svc = SettingsService(database);

    await svc.init();

    return svc;
  }

  final ObjectBox _db;

  SettingsService(ObjectBox db) : _db = db;

  ObservableFeatureFlag get(String flagName) {
    if (_flagMemo.containsKey(flagName)) {
      return _flagMemo[flagName]!;
    }

    final query =
        _db.features.query(FeatureFlag_.name.equals(flagName)).build();

    final r = query.findFirst();

    query.close();

    if (r == null) {
      throw 'Not Found';
    }

    _flagMemo[flagName] = ObservableFeatureFlag.fromFlag(
      r,
      (v) => set(r, v),
    );

    return _flagMemo[flagName]!;
  }

  void set(Setting flag, bool enabled) {
    print('Setting flag');
    _db.features.put(flag.copyWith(enabled: enabled));
  }

  bool isEnabled(Setting flag) => _db.features.get(flag.id)?.enabled == true;

  bool isDisabled(Setting flag) => _db.features.get(flag.id)?.enabled == false;

  @override
  Future<void> init() async {
    final features = await _db.features.getAllAsync();

    final missing = _featureFlags.where(
      (feature) => !features.contains(feature.id),
    );

    await _db.features.putManyAsync(missing.toList());
  }
}
