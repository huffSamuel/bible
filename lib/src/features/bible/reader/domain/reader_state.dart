import 'package:bible/src/common/data/optional.dart';

class ReaderState {
  final int? selectedChapterIndex;
  final String? selectedBookId;

  const ReaderState({
    this.selectedBookId,
    this.selectedChapterIndex,
  });

  factory ReaderState.fromJson(Map<String, dynamic> json) {
    return ReaderState(
      selectedChapterIndex: json['selectedChapterIndex'] as int?,
      selectedBookId: json['selectedBookId'] as String?,
    );
  }

  ReaderState copyWith({
    Optional<int>? selectedChapterIndex,
    Optional<String>? selectedBookId,
  }) {
    return ReaderState(
      selectedBookId:
          selectedBookId == null ? this.selectedBookId : selectedBookId.value,
      selectedChapterIndex: selectedChapterIndex == null
          ? this.selectedChapterIndex
          : selectedChapterIndex.value,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'selectedChapterIndex': selectedChapterIndex,
      'selectedBookId': selectedBookId,
    };
  }
}
