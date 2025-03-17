import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_chapter.g.dart';

@Riverpod(keepAlive: true)
class CurrentChapter extends _$CurrentChapter {
  @override
  int? build() {
    return null;
  }

  void next() {

  }

  void previous() {

  }

  void select(int chapter) {
    state = chapter;
  }
}