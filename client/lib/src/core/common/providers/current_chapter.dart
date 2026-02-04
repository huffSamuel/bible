import '../../ioc.dart';
import '../services/dialog_service.dart';
import '../../presentation/widgets/dialog_manager.dart';
import '../../../features/reader/presentation/select_location_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'current_book.dart';

part 'current_chapter.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentBookIndex])
class CurrentChapterIndex extends _$CurrentChapterIndex {
  final _dialogService = ioc<DialogService>();

  @override
  Future<int?> build() async {
    ref.listen(currentBookIndexProvider, _onBookChanged);
    // load from shared preference
    return null;
  }

  void _onBookChanged(AsyncValue<int?>? previous, AsyncValue<int?>? next) {
    if (previous?.value == next?.value) {
      return;
    }

    if (next == null || !next.hasValue || next.value == null) {
      _promptSelectLocation();
      state = AsyncData(null);
    } else {
      state = AsyncData(0);
    }
  }

  void _promptSelectLocation() {
    _dialogService.showDialog((_) => SelectLocationScreen());
  }

  void select(int index) {
    state = AsyncData(index);
  }

  void next() {
    select(state.value! + 1);
  }

  void previous() {
    select(state.value! - 1);
  }
}
