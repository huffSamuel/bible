import 'package:freezed_annotation/freezed_annotation.dart';

abstract class AsyncInitService {

  @mustBeOverridden
  Future<void> init();
}
