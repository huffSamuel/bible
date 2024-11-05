class UnmatchedTextError extends Error {
  final String text;

  UnmatchedTextError({required this.text});

  @override
  String toString() {
    return 'Unable to match text: $text';
  }
}