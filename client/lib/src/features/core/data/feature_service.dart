import 'package:bible/objectbox.g.dart';
import 'package:bible/src/features/core/data/observable_feature_flag.dart';
import 'package:injectable/injectable.dart';

import '../../../common/data/object_box.dart';
import '../domain/feature_flag.dart';
import 'async_init_service.dart';

class FeatureFlags {
  static FeatureFlag hideNavigationOnReaderScroll = FeatureFlag(
    id: 1,
    name: 'hide_navigation_on_reader_scroll',
    description:
        'Hide the navigation bar when scrolling the reader so more text is visible.',
    enabled: false,
    segment: 'reader',
  );
}

final _featureFlags = <FeatureFlag>[
  FeatureFlags.hideNavigationOnReaderScroll,
];

@injectable
@preResolve
@singleton
class FeatureService extends AsyncInitService {
  final _flagMemo = <String, ObservableFeatureFlag>{};

  @factoryMethod
  static Future<FeatureService> create(ObjectBox database) async {
    final svc = FeatureService(database);

    await svc.init();

    return svc;
  }

  final ObjectBox _db;

  FeatureService(ObjectBox db) : _db = db;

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

  void set(FeatureFlag flag, bool enabled) {
    print('Setting flag');
    _db.features.put(flag.copyWith(enabled: enabled));
  }

  bool isEnabled(FeatureFlag flag) =>
      _db.features.get(flag.id)?.enabled == true;

  bool isDisabled(FeatureFlag flag) =>
      _db.features.get(flag.id)?.enabled == false;

  @override
  Future<void> init() async {
    final features = await _db.features.getAllAsync();

    final missing = _featureFlags.where(
      (feature) => !features.contains(feature.id),
    );

    await _db.features.putManyAsync(missing.toList());
  }
}
