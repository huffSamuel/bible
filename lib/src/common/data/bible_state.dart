import 'optional.dart';

class BibleState {
  final int versionId;
  final int? chapterIndex;
  final String? bookId;

  BibleState({
    this.versionId = 1,
    this.chapterIndex,
    this.bookId,
  });

  BibleState copyWith({
    int? versionId,
    Optional<int>? chapterIndex,
    Optional<String>? bookId,
  }) {
    return BibleState(
      versionId: versionId ?? this.versionId,
      chapterIndex:
          chapterIndex == null ? this.chapterIndex : chapterIndex.value,
      bookId: bookId == null ? this.bookId : bookId.value,
    );
  }

  factory BibleState.fromJson(Map<String, dynamic> json) {
    return BibleState(
      versionId: json['versionId'],
      chapterIndex: json['chapterIndex'] as int?,
      bookId: json['bookId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'versionId': versionId,
      'chapterIndex': chapterIndex,
      'bookId': bookId,
    };
  }
}
