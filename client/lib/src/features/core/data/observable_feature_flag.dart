import 'dart:async';

import 'package:bible/src/common/common/callback.dart';
import 'package:bible/src/features/core/domain/feature_flag.dart';
import 'package:rxdart/subjects.dart';

class ObservableFeatureFlag {
  final String name;
  final String description;
  final String? segment;

  final Callback<bool> _onUpdate;

  final BehaviorSubject<bool> _subject;

  Stream<bool> get enabled$ => _subject.stream;

  void set(bool enabled) {
    _onUpdate(enabled);
    _subject.add(enabled);
  }

  ObservableFeatureFlag({
    required this.name,
    required this.description,
    this.segment,
    required bool initialValue,
    required Callback<bool> onUpdate,
  })  : _onUpdate = onUpdate,
        _subject = BehaviorSubject.seeded(initialValue);

  factory ObservableFeatureFlag.fromFlag(
    FeatureFlag flag,
    Callback<bool> onUpdate,
  ) {
    return ObservableFeatureFlag(
      name: flag.name,
      description: flag.description,
      segment: flag.segment,
      initialValue: flag.enabled,
      onUpdate: onUpdate,
    );
  }
}
