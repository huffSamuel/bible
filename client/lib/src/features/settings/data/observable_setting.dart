import 'dart:async';

import 'package:rxdart/subjects.dart';

import '../../../common/common/callback.dart';
import '../../core/domain/feature_flag.dart';

class ObservableFeatureFlag {
  final String name;

  final Callback<bool> _onUpdate;

  final BehaviorSubject<bool> _subject;

  Stream<bool> get enabled$ => _subject.stream;

  void set(bool enabled) {
    _onUpdate(enabled);
    _subject.add(enabled);
  }

  ObservableFeatureFlag({
    required this.name,
    required bool initialValue,
    required Callback<bool> onUpdate,
  })  : _onUpdate = onUpdate,
        _subject = BehaviorSubject.seeded(initialValue);

  factory ObservableFeatureFlag.fromFlag(
    Setting flag,
    Callback<bool> onUpdate,
  ) {
    return ObservableFeatureFlag(
      name: flag.name,
      initialValue: flag.enabled,
      onUpdate: onUpdate,
    );
  }
}
