import 'package:bible/src/common/data/optional.dart';

class ReaderState {
  final double scrollOffset;

  const ReaderState({
    this.scrollOffset = 0,
  });

  factory ReaderState.fromJson(Map<String, dynamic> json) {
    return ReaderState(
      scrollOffset: json['scrollOffset'] as double,
    );
  }

  ReaderState copyWith({
    Optional<int>? selectedChapterIndex,
    double? scrollOffset,
  }) {
    return ReaderState(
      scrollOffset: scrollOffset ?? this.scrollOffset,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'scrollOffset': scrollOffset,
    };
  }
}
