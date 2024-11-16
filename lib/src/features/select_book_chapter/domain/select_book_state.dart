import '../../../common/data/optional.dart';

class SelectBookState {
  final double scrollOffset;
  final String? selectedBookId;

  SelectBookState({
    this.scrollOffset = 0.0,
    this.selectedBookId,
  });

  SelectBookState copyWith({
    double? scrollOffset,
    Optional<String>? selectedBookId,
  }) {
    return SelectBookState(
      scrollOffset: scrollOffset ?? this.scrollOffset,
      selectedBookId:
          selectedBookId == null ? this.selectedBookId : selectedBookId.value,
    );
  }
}
