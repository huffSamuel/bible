class SelectBookState {
  final double scrollOffset;

  SelectBookState({
    this.scrollOffset = 0.0,
  });

  SelectBookState copyWith({
    double? scrollOffset,
  }) {
    return SelectBookState(
      scrollOffset: scrollOffset ?? this.scrollOffset,
    );
  }

  factory SelectBookState.fromJson(Map<String, dynamic> json) {
    return SelectBookState(
      scrollOffset: json['scroll_offset'] as double? ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'scroll_offset': scrollOffset,
    };
  }
}
