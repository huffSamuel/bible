import 'dart:async';

import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@singleton
class DialogService {
  final _controller = StreamController<WidgetBuilder>();

  Stream<WidgetBuilder> get stream => _controller.stream;

  showDialog(WidgetBuilder builder) {
    _controller.add(builder);
  }
}
