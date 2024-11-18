import 'package:bible/src/common/data/optional.dart';

class ReaderState {
  final int? selectedChapterIndex;

  const ReaderState({
    this.selectedChapterIndex,
  });

  factory ReaderState.fromJson(Map<String, dynamic> json) {
    return ReaderState(
      selectedChapterIndex: json['selectedChapterIndex'] as int?,
    );
  }

  ReaderState copyWith({
    Optional<int>? selectedChapterIndex,
  }) {
    return ReaderState(
      selectedChapterIndex: selectedChapterIndex == null
          ? this.selectedChapterIndex
          : selectedChapterIndex.value,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'selectedChapterIndex': selectedChapterIndex,
    };
  }
}
