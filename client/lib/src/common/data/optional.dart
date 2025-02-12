class Optional<T> {
  final T? value;

  Optional({this.value});

  factory Optional.none() {
    return Optional();
  }

  factory Optional.some(T value) {
    return Optional(value: value);
  }
}