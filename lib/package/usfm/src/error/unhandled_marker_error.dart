class UnhandledMarkerError extends Error {
  final String marker;

  UnhandledMarkerError({required this.marker});
}