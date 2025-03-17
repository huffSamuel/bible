import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reader_scale.g.dart';

const _scaleStep = 0.1;
const _max = 2;
const _min = .5;

@Riverpod(keepAlive: true)
class ReaderScale extends _$ReaderScale {
  @override
  double build() {
    return 1;
  }

  void scaleUp() {
    state = state + _scaleStep;
  }

  void scaleDown() {
    state = state - _scaleStep;
  }
}

@riverpod
bool canScaleDown(Ref ref) => ref.watch(readerScaleProvider) > _min;

@riverpod
bool canScaleUp(Ref ref) => ref.watch(readerScaleProvider) < _max;