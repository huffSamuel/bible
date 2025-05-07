import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../common/ioc.dart';
import '../../../core/data/bible.dart';
import '../bible_repository.dart';

part 'current_bible.g.dart';

@Riverpod(keepAlive: true)
class CurrentBible extends _$CurrentBible {
  final _repository = ioc<CurrentBibleRepository>();

  @override
  Bible build() {
    return _repository.get();
  }

  Future<void> set(Bible bible) async {
    await _repository.set(bible);
    state = bible;
  }
}
