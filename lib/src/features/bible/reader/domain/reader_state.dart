import 'package:bible/src/common/data/optional.dart';

class ReaderState {
  final int? selectedChapterIndex;
  final String? selectedBookId;
  final int? selectedVersion;

  const ReaderState({
    this.selectedBookId,
    this.selectedChapterIndex,
    this.selectedVersion = 1,
  });

  factory ReaderState.fromJson(Map<String, dynamic> json) {
    return ReaderState(
      selectedChapterIndex: json['selectedChapterIndex'] as int?,
      selectedBookId: json['selectedBookId'] as String?,
      selectedVersion: json['selectedVersion'] as int?,
    );
  }

  ReaderState copyWith({
    Optional<int>? selectedChapterIndex,
    Optional<String>? selectedBookId,
    Optional<int>? selectedVersion,
  }) {
    return ReaderState(
      selectedBookId:
          selectedBookId == null ? this.selectedBookId : selectedBookId.value,
      selectedChapterIndex: selectedChapterIndex == null
          ? this.selectedChapterIndex
          : selectedChapterIndex.value,
      selectedVersion: selectedVersion == null
          ? this.selectedVersion
          : selectedVersion.value,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'selectedChapterIndex': selectedChapterIndex,
      'selectedBookId': selectedBookId,
      'selectedVersion': selectedVersion,
    };
  }
}
