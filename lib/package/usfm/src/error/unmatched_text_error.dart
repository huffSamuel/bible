class UnmatchedTextError extends Error {
  final String text;

  UnmatchedTextError({required this.text});
}