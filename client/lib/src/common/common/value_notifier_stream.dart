import 'dart:async';

import 'package:flutter/foundation.dart';

class ValueNotifierStream<T> extends Stream<T> {
  final ValueNotifier<T> _notifier;
  final _controller = StreamController<T>();

  ValueNotifierStream({required ValueNotifier<T> notifier})
      : _notifier = notifier {
    _controller.add(_notifier.value);

    _notifier.addListener(_onNotification);
  }

  void _onNotification() {
    _controller.add(_notifier.value);
  }

  @override
  StreamSubscription<T> listen(
    void Function(T event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) =>
      _controller.stream.listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );

  void close() {
    _notifier.removeListener(_onNotification);
    _controller.close();
  }
}
